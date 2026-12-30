import 'package:farm2fork_mobile/core/localization/generated/app_localizations.dart';
import 'package:farm2fork_mobile/features/marketplace/data/models/product.dart';
import 'package:farm2fork_mobile/features/marketplace/data/models/product_category.dart';
import 'package:farm2fork_mobile/features/orders/data/models/order.dart';
import 'package:farm2fork_mobile/features/payments/data/models/payment.dart';
import 'package:farm2fork_mobile/features/shipments/data/models/shipment.dart';
import 'package:farm2fork_mobile/features/traceability/data/models/journey.dart';
import 'package:farm2fork_mobile/features/traceability/data/models/order_trace.dart';
import 'package:farm2fork_mobile/features/traceability/data/models/product_trace.dart';
import 'package:farm2fork_mobile/features/traceability/presentation/widgets/journey_card.dart';
import 'package:farm2fork_mobile/features/traceability/presentation/widgets/trace_journey_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

DateTime _day(int day) => DateTime(2026, 8, day, 10);

TraceEvent _event(
  TraceEventType type,
  int day, {
  String? ref = 'D1',
  String id = '',
}) => TraceEvent(
  id: '${type.name}$day$ref$id',
  type: type,
  occurredAt: _day(day),
  reference: ref,
  ledger: const TraceLedger(status: TraceLedgerStatus.confirmed),
);

ProductTrace _product(
  List<TraceEvent> events, {
  ProductStatus status = ProductStatus.active,
}) => ProductTrace(
  product: TraceProductSummary(
    id: '6a2fe77bb77795516febc287',
    name: 'Chaunsa Mangoes',
    category: ProductCategory.fruits,
    unit: ProductUnit.kg,
    status: status,
    listedAt: _day(1),
  ),
  events: events,
  totalEvents: events.length,
  confirmedEvents: events.length,
  originVerified: true,
);

OrderTrace _orderTrace(List<TraceEvent> events, {String status = 'paid'}) =>
    OrderTrace(
      id: 'o1',
      reference: 'O1',
      status: status,
      paidAt: _day(2),
      items: const [],
      events: events,
      confirmedEvents: 0,
      totalEvents: 0,
      originVerified: false,
      ledgerCheck: null,
    );

Order _order(OrderStatus status, {bool sent = false}) => Order(
  id: 'o1',
  buyerId: 'b',
  farmerId: 'f',
  items: const [],
  totalAmount: 1,
  platformFeePercent: 0,
  platformFeeAmount: 0,
  grandTotal: 1,
  shippingAddress: const OrderAddress(street: '', city: '', province: ''),
  status: status,
  shipmentId: sent ? 's1' : null,
  createdAt: _day(1),
  updatedAt: _day(9),
);

Payment _payment(PaymentStatus status) => Payment(
  id: 'p1',
  orderId: 'o1',
  amount: 1,
  currency: 'PKR',
  status: status,
  createdAt: _day(1),
);

Shipment _shipment(
  List<ShipmentStatus> history, {
  Map<String, dynamic>? issue,
}) {
  const address = ShipmentAddress(street: '', city: '', province: '');
  return Shipment(
    id: 's1',
    orderId: 'o1',
    transporterId: 't',
    status: history.last,
    pickupAddress: address,
    deliveryAddress: address,
    statusHistory: [
      for (final (i, status) in history.indexed)
        ShipmentStatusUpdate(
          status: status,
          timestamp: _day(3 + i),
          note: '',
          updatedBy: '',
        ),
    ],
    issue: issue,
    createdAt: _day(3),
    updatedAt: _day(9),
  );
}

const _assigned = TraceEventType.shipmentAssigned;
const _pickedUp = TraceEventType.shipmentPickedUp;
const _inTransit = TraceEventType.shipmentInTransit;
const _issue = TraceEventType.shipmentIssueReported;

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  Locale locale = const Locale('en'),
  bool still = false,
  double textScale = 1,
}) async {
  tester.view.physicalSize = const Size(360, 780);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (_, _) => MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, app) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            disableAnimations: still,
            textScaler: TextScaler.linear(textScale),
          ),
          child: app!,
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  group('public order journey', () {
    final cases = <String, (List<TraceEvent>, JourneyPhase, double, double)>{
      'paid only': ([], JourneyPhase.awaitingTransporter, 0.25, 0.25),
      'assigned': ([_event(_assigned, 3)], JourneyPhase.assigned, .375, .375),
      'reassigned': (
        [_event(_assigned, 3), _event(TraceEventType.shipmentReassigned, 4)],
        JourneyPhase.reassigned,
        .375,
        .375,
      ),
      'picked up': (
        [_event(_assigned, 3), _event(_pickedUp, 4)],
        JourneyPhase.pickedUp,
        .5,
        .5,
      ),
      'in transit': (
        [_event(_pickedUp, 4), _event(_inTransit, 5)],
        JourneyPhase.inTransit,
        .75,
        .75,
      ),
      'on hold keeps its place': (
        [_event(_pickedUp, 4), _event(_inTransit, 5), _event(_issue, 6)],
        JourneyPhase.problem,
        .75,
        .75,
      ),
      'resumed': (
        [
          _event(_inTransit, 5),
          _event(_issue, 6),
          _event(TraceEventType.shipmentResumed, 7),
        ],
        JourneyPhase.resumed,
        .75,
        .75,
      ),
      'resumed before pickup': (
        [
          _event(_assigned, 3),
          _event(_issue, 4),
          _event(TraceEventType.shipmentResumed, 5),
        ],
        JourneyPhase.assigned,
        .375,
        .375,
      ),
      'returned goes back to the barn': (
        [
          _event(_inTransit, 5),
          _event(_issue, 6),
          _event(TraceEventType.shipmentReturned, 7),
        ],
        JourneyPhase.returned,
        .5,
        .75,
      ),
      'delivered': (
        [_event(TraceEventType.shipmentDelivered, 8)],
        JourneyPhase.delivered,
        1,
        1,
      ),
    };
    for (final MapEntry(:key, :value) in cases.entries) {
      test(key, () {
        final journey = Journey.fromOrderTrace(_orderTrace(value.$1));
        expect(
          (journey.phase, journey.position, journey.reached),
          (value.$2, value.$3, value.$4),
        );
        expect(journey.stops.first.at, isNull, reason: 'no public order date');
      });
    }

    test('the order status fills in for missing ledger events', () {
      JourneyPhase phase(String status) =>
          Journey.fromOrderTrace(_orderTrace([], status: status)).phase;
      expect(phase('processing'), JourneyPhase.assigned);
      expect(phase('shipped'), JourneyPhase.pickedUp);
      expect(phase('delivered'), JourneyPhase.delivered);
    });
  });

  group('private order journey', () {
    test('before and without a delivery', () {
      JourneyPhase phase(Order order, [PaymentStatus? paid]) =>
          Journey.fromOrder(
            order,
            payment: paid == null ? null : _payment(paid),
          ).phase;
      expect(phase(_order(OrderStatus.pending)), JourneyPhase.unpaid);
      expect(
        phase(_order(OrderStatus.pending), PaymentStatus.failed),
        JourneyPhase.paymentFailed,
      );
      expect(phase(_order(OrderStatus.cancelled)), JourneyPhase.cancelled);
      expect(
        phase(_order(OrderStatus.cancelled), PaymentStatus.refunded),
        JourneyPhase.refunded,
      );
      expect(
        phase(_order(OrderStatus.cancelled, sent: true)),
        JourneyPhase.returned,
      );
      expect(phase(_order(OrderStatus.paid)), JourneyPhase.awaitingTransporter);
    });

    test('with a delivery', () {
      const a = ShipmentStatus.assigned, p = ShipmentStatus.pickedUp;
      const t = ShipmentStatus.inTransit, f = ShipmentStatus.failed;
      Journey journey(
        OrderStatus status,
        List<ShipmentStatus> history, [
        Map<String, dynamic>? issue,
      ]) => Journey.fromOrder(
        _order(status, sent: true),
        shipment: _shipment(history, issue: issue),
      );
      const open = OrderStatus.processing;
      expect(journey(open, [a]).phase, JourneyPhase.assigned);
      expect(journey(open, [a, f, a]).phase, JourneyPhase.reassigned);
      expect(journey(open, [a, p]).phase, JourneyPhase.pickedUp);
      expect(journey(open, [a, p, t]).phase, JourneyPhase.inTransit);
      expect(
        journey(open, [a, p, t, f, t], {'resolvedAt': 'x'}).phase,
        JourneyPhase.resumed,
      );
      final held = journey(open, [a, p, f], {'reason': 'x'});
      expect((held.phase, held.position), (JourneyPhase.problem, .5));
      final back = journey(OrderStatus.cancelled, [a, p, t, f], {});
      expect(
        (back.phase, back.position, back.reached),
        (JourneyPhase.returned, .5, .75),
      );
    });
  });

  group('product deliveries', () {
    test('an unsold listing follows its status', () {
      JourneyPhase phase(ProductStatus status) =>
          DeliveryLane.of(_product([], status: status)).single.journey.phase;
      expect(phase(ProductStatus.active), JourneyPhase.listed);
      expect(phase(ProductStatus.soldOut), JourneyPhase.soldOut);
      expect(phase(ProductStatus.inactive), JourneyPhase.unlisted);
    });

    test('one lane per delivery, spare sales wait, latest first', () {
      final lanes = DeliveryLane.of(
        _product([
          _event(TraceEventType.paymentConfirmed, 2, ref: 'S1'),
          _event(TraceEventType.shipmentDelivered, 3),
          _event(TraceEventType.paymentConfirmed, 4, ref: 'S2'),
          _event(TraceEventType.paymentConfirmed, 6, ref: 'S3'),
          _event(_assigned, 5, ref: 'D2'),
        ]),
      );
      expect(lanes.map((lane) => lane.reference), [null, 'D2', 'D1']);
      expect(lanes.first.journey.phase, JourneyPhase.awaitingTransporter);
    });

    test('per-product copies of one delivery step merge', () {
      final steps = JourneyStep.of([
        _event(_pickedUp, 4, id: 'a'),
        _event(_pickedUp, 4, id: 'b'),
        _event(_pickedUp, 5),
      ]);
      expect(steps.map((step) => step.ledgers.length), [2, 1]);
    });
  });

  group('journey card', () {
    final held = Journey.fromOrderTrace(
      _orderTrace([_event(_inTransit, 5), _event(_issue, 6)]),
    );
    final moving = Journey.fromOrderTrace(_orderTrace([_event(_inTransit, 5)]));

    Widget card(Journey journey) => SingleChildScrollView(
      child: JourneyCard(journey: journey, kind: JourneyKind.order),
    );

    testWidgets('says every stop and its state', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(tester, card(held));
      await tester.pumpAndSettle();
      expect(find.text('Delivery on hold'), findsOneWidget);
      expect(find.bySemanticsLabel('Paid, Done, Aug 2'), findsOneWidget);
      expect(find.bySemanticsLabel('Delivered, On hold'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('runs on only while a transporter is moving', (tester) async {
      await _pump(tester, card(moving));
      await tester.pump(const Duration(seconds: 30));
      expect(tester.hasRunningAnimations, isTrue);

      await _pump(tester, card(held));
      await tester.pumpAndSettle();
      expect(tester.hasRunningAnimations, isFalse);

      await tester.tap(find.byTooltip('Play again'));
      await tester.pump();
      expect(tester.hasRunningAnimations, isTrue);
      await tester.pumpAndSettle();
    });

    testWidgets('holds still when animations are off', (tester) async {
      await _pump(tester, card(moving), still: true);
      expect(tester.hasRunningAnimations, isFalse);
      expect(find.byTooltip('Play again'), findsNothing);
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('fits a small phone with large text ($locale)', (
        tester,
      ) async {
        for (final journey in [held, moving]) {
          await _pump(
            tester,
            card(journey),
            locale: locale,
            still: true,
            textScale: 1.6,
          );
          expect(tester.takeException(), isNull);
        }
      });
    }

    testWidgets('picking a delivery changes the road and the steps', (
      tester,
    ) async {
      await _pump(
        tester,
        TraceJourneyView(
          trace: _product([
            _event(TraceEventType.shipmentDelivered, 3),
            _event(_pickedUp, 5, ref: 'D2'),
          ]),
        ),
        still: true,
      );
      expect(find.text('Picked up from the farm'), findsOneWidget);
      final chip = find.textContaining('Delivered to the buyer');
      await tester.ensureVisible(chip);
      await tester.tap(chip);
      await tester.pump();
      expect(
        find.text('The journey from the farm to the buyer is complete.'),
        findsOneWidget,
      );
      expect(find.text('Picked up from the farm'), findsNothing);
    });
  });
}
