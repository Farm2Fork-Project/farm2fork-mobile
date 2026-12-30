import 'dart:math';

import 'package:farm2fork_mobile/features/marketplace/data/models/product.dart';
import 'package:farm2fork_mobile/features/orders/data/models/order.dart';
import 'package:farm2fork_mobile/features/payments/data/models/payment.dart';
import 'package:farm2fork_mobile/features/shipments/data/models/shipment.dart';
import 'order_trace.dart';
import 'product_trace.dart';

/// One picture of where produce (or an order) is, derived only from what the
/// server recorded. The web app has the same model in `lib/trace/journey.ts`;
/// keep them in step.
enum JourneyPhase {
  // Before a sale.
  listed(JourneyTone.waiting),
  soldOut(JourneyTone.ended),
  unlisted(JourneyTone.ended),
  // Before a payment settles (private order screens only).
  unpaid(JourneyTone.waiting),
  paymentFailed(JourneyTone.problem),
  cancelled(JourneyTone.ended),
  // Paid.
  awaitingTransporter(JourneyTone.waiting),
  assigned(JourneyTone.moving),
  reassigned(JourneyTone.moving),
  pickedUp(JourneyTone.waiting),
  inTransit(JourneyTone.moving),
  resumed(JourneyTone.moving),
  delivered(JourneyTone.done),
  problem(JourneyTone.problem),
  returned(JourneyTone.ended),
  refunded(JourneyTone.ended);

  const JourneyPhase(this.tone);
  final JourneyTone tone;
}

enum JourneyTone { waiting, moving, done, problem, ended }

enum JourneyStopId {
  start(0),
  paid(0.25),
  pickedUp(0.5),
  inTransit(0.75),
  delivered(1);

  const JourneyStopId(this.position);
  final double position;
}

enum JourneyStopState { done, current, upcoming, problem, skipped }

class JourneyStop {
  const JourneyStop(this.id, this.state, [this.at]);
  final JourneyStopId id;
  final JourneyStopState state;
  final DateTime? at;
}

/// The transporter is on the way to the farm: between "paid" and "picked up".
const _toFarm = 0.375;

typedef _Times = Map<JourneyStopId, DateTime?>;

class Journey {
  const Journey._({
    required this.phase,
    required this.stops,
    required this.position,
    required this.reached,
    this.updatedAt,
  });

  factory Journey._at(
    JourneyPhase phase,
    double reached,
    _Times times, [
    DateTime? updatedAt,
  ]) {
    final open = JourneyStopId.values
        .where((id) => id.position > reached)
        .firstOrNull;
    return Journey._(
      phase: phase,
      reached: reached,
      position: phase == JourneyPhase.returned || phase == JourneyPhase.refunded
          ? min(reached, JourneyStopId.pickedUp.position)
          : reached,
      updatedAt: updatedAt,
      stops: [
        for (final id in JourneyStopId.values)
          if (id.position <= reached)
            JourneyStop(id, JourneyStopState.done, times[id])
          else if (phase.tone == JourneyTone.ended)
            JourneyStop(id, JourneyStopState.skipped)
          else if (id != open)
            JourneyStop(id, JourneyStopState.upcoming)
          else
            JourneyStop(
              id,
              phase.tone == JourneyTone.problem
                  ? JourneyStopState.problem
                  : JourneyStopState.current,
            ),
      ],
    );
  }

  /// The public journey of one paid order.
  factory Journey.fromOrderTrace(OrderTrace trace) => _foldDelivery(
    trace.events.where((e) => e.type.isDelivery),
    // The public record has no order date, only when it was paid.
    {JourneyStopId.paid: trace.paidAt},
  )._trustingStatus(trace.status);

  /// The private view of an order, which also covers unpaid and cancelled ones.
  factory Journey.fromOrder(
    Order order, {
    Payment? payment,
    Shipment? shipment,
  }) {
    final times = <JourneyStopId, DateTime?>{
      JourneyStopId.start: order.createdAt,
      JourneyStopId.paid: payment?.paidAt,
    };
    final refunded = payment?.status == PaymentStatus.refunded;
    if (order.status == OrderStatus.pending) {
      return payment?.status == PaymentStatus.failed
          ? Journey._at(JourneyPhase.paymentFailed, 0, times, order.updatedAt)
          : Journey._at(JourneyPhase.unpaid, 0, times, order.createdAt);
    }
    if (shipment == null) {
      if (refunded) {
        return Journey._at(
          JourneyPhase.refunded,
          JourneyStopId.paid.position,
          times,
          order.updatedAt,
        );
      }
      if (order.status == OrderStatus.cancelled) {
        // An order that already had a delivery can only be cancelled by a return.
        return order.shipmentId != null
            ? Journey._at(
                JourneyPhase.returned,
                JourneyStopId.pickedUp.position,
                times,
                order.updatedAt,
              )
            : Journey._at(JourneyPhase.cancelled, 0, times, order.updatedAt);
      }
      return Journey._at(
        JourneyPhase.awaitingTransporter,
        JourneyStopId.paid.position,
        times,
        order.updatedAt,
      )._trustingStatus(order.status.name);
    }

    final history = shipment.statusHistory;
    DateTime? when(ShipmentStatus status) =>
        history.where((e) => e.status == status).firstOrNull?.timestamp;
    times[JourneyStopId.pickedUp] = when(ShipmentStatus.pickedUp);
    times[JourneyStopId.inTransit] = when(ShipmentStatus.inTransit);
    times[JourneyStopId.delivered] =
        shipment.actualDelivery ?? when(ShipmentStatus.delivered);
    final reached =
        [
          JourneyStopId.delivered,
          JourneyStopId.inTransit,
          JourneyStopId.pickedUp,
        ].where((id) => times[id] != null).firstOrNull?.position ??
        _toFarm;
    final updatedAt = history.lastOrNull?.timestamp ?? shipment.updatedAt;

    if (order.status == OrderStatus.delivered ||
        shipment.status == ShipmentStatus.delivered) {
      return Journey._at(JourneyPhase.delivered, 1, times, updatedAt);
    }
    if (refunded || order.status == OrderStatus.cancelled) {
      return Journey._at(
        refunded ? JourneyPhase.refunded : JourneyPhase.returned,
        reached,
        times,
        updatedAt,
      );
    }
    // Reassigning clears the reported issue; resuming keeps it as resolved.
    final reassigned =
        shipment.issue == null &&
        history.where((e) => e.status == ShipmentStatus.assigned).length > 1;
    return switch (shipment.status) {
      ShipmentStatus.failed => Journey._at(
        JourneyPhase.problem,
        reached,
        times,
        updatedAt,
      ),
      ShipmentStatus.inTransit => Journey._at(
        shipment.issue?['resolvedAt'] != null
            ? JourneyPhase.resumed
            : JourneyPhase.inTransit,
        JourneyStopId.inTransit.position,
        times,
        updatedAt,
      ),
      ShipmentStatus.pickedUp => Journey._at(
        JourneyPhase.pickedUp,
        JourneyStopId.pickedUp.position,
        times,
        updatedAt,
      ),
      _ => Journey._at(
        reassigned ? JourneyPhase.reassigned : JourneyPhase.assigned,
        _toFarm,
        times,
        updatedAt,
      ),
    };
  }

  final JourneyPhase phase;
  final List<JourneyStop> stops;

  /// Where the produce is now, from 0 to 1 (the buyer). Up to 0.5, the pickup
  /// point, it is still on the farm.
  final double position;

  /// The furthest it got. Differs from [position] only after a return.
  final double reached;

  /// When the latest recorded step happened.
  final DateTime? updatedAt;

  JourneyTone get tone => phase.tone;

  /// Replays one delivery's events in order; the last one decides the phase.
  static Journey _foldDelivery(Iterable<TraceEvent> events, _Times start) {
    final times = {...start};
    var phase = JourneyPhase.awaitingTransporter;
    var reached = JourneyStopId.paid.position;
    var updatedAt = start[JourneyStopId.paid] ?? start[JourneyStopId.start];

    void arrive(JourneyPhase next, JourneyStopId stop, DateTime at) {
      phase = next;
      reached = stop.position;
      times[stop] = at;
    }

    for (final event in events) {
      final at = event.occurredAt;
      switch (event.type) {
        case TraceEventType.listed || TraceEventType.paymentConfirmed:
          continue;
        case TraceEventType.shipmentAssigned:
          phase = JourneyPhase.assigned;
          reached = _toFarm;
        case TraceEventType.shipmentReassigned:
          phase = JourneyPhase.reassigned;
          reached = _toFarm;
        case TraceEventType.shipmentPickedUp:
          arrive(JourneyPhase.pickedUp, JourneyStopId.pickedUp, at);
        case TraceEventType.shipmentInTransit:
          arrive(JourneyPhase.inTransit, JourneyStopId.inTransit, at);
        case TraceEventType.shipmentDelivered:
          arrive(JourneyPhase.delivered, JourneyStopId.delivered, at);
        case TraceEventType.shipmentFailed ||
            TraceEventType.shipmentIssueReported:
          phase = JourneyPhase.problem;
        case TraceEventType.shipmentResumed:
          // The transporter carries on from wherever the produce was held.
          final collected = reached >= JourneyStopId.pickedUp.position;
          phase = collected ? JourneyPhase.resumed : JourneyPhase.assigned;
          reached = collected ? JourneyStopId.inTransit.position : _toFarm;
        case TraceEventType.shipmentReturned:
          phase = JourneyPhase.returned;
      }
      updatedAt = at;
    }
    return Journey._at(phase, reached, times, updatedAt);
  }

  /// Older orders can lack ledger events; the order's own status fills the gap.
  Journey _trustingStatus(String status) {
    final times = {for (final stop in stops) stop.id: stop.at};
    if (status == 'delivered' && phase != JourneyPhase.delivered) {
      return Journey._at(JourneyPhase.delivered, 1, times, updatedAt);
    }
    if (phase != JourneyPhase.awaitingTransporter) return this;
    return switch (status) {
      'shipped' => Journey._at(
        JourneyPhase.pickedUp,
        JourneyStopId.pickedUp.position,
        times,
        updatedAt,
      ),
      'processing' => Journey._at(
        JourneyPhase.assigned,
        _toFarm,
        times,
        updatedAt,
      ),
      _ => this,
    };
  }
}

class DeliveryLane {
  const DeliveryLane(this.reference, this.journey);

  /// Public delivery reference, or null for a sale still awaiting pickup.
  final String? reference;
  final Journey journey;

  /// A listing can be sold many times, so its journey is one lane per delivery,
  /// latest activity first. Sales and deliveries are not linked publicly, but
  /// every sale gets exactly one delivery, so spare sales are still waiting.
  static List<DeliveryLane> of(ProductTrace trace) {
    final start = trace.product.listedAt;
    final deliveries = <String, List<TraceEvent>>{};
    for (final event in trace.events.where((e) => e.type.isDelivery)) {
      deliveries.putIfAbsent(event.reference ?? '', () => []).add(event);
    }
    final sales = trace.events
        .where((e) => e.type == TraceEventType.paymentConfirmed)
        .toList();
    // With one sale and one delivery there is no doubt they belong together.
    final paid = sales.length == 1 && deliveries.length == 1
        ? sales.single.occurredAt
        : null;
    final lanes = [
      for (final MapEntry(:key, :value) in deliveries.entries)
        DeliveryLane(
          key,
          Journey._foldDelivery(value, {
            JourneyStopId.start: start,
            JourneyStopId.paid: paid,
          }),
        ),
      if (sales.length > deliveries.length)
        DeliveryLane(
          null,
          Journey._foldDelivery(const [], {
            JourneyStopId.start: start,
            JourneyStopId.paid: sales.last.occurredAt,
          }),
        ),
    ];
    if (lanes.isEmpty) {
      final phase = switch (trace.product.status) {
        ProductStatus.active => JourneyPhase.listed,
        ProductStatus.soldOut => JourneyPhase.soldOut,
        ProductStatus.inactive => JourneyPhase.unlisted,
      };
      return [
        DeliveryLane(
          null,
          Journey._at(phase, 0, {JourneyStopId.start: start}, start),
        ),
      ];
    }
    return lanes..sort(
      (a, b) => (b.journey.updatedAt ?? start).compareTo(
        a.journey.updatedAt ?? start,
      ),
    );
  }
}

/// One step of the timeline with every ledger proof behind it.
class JourneyStep {
  JourneyStep(this.event) : ledgers = [event.ledger];
  final TraceEvent event;
  final List<TraceLedger> ledgers;

  /// The ledger keeps one record per product, so an order with three products
  /// records each delivery step three times. Those become one step here.
  static List<JourneyStep> of(Iterable<TraceEvent> events) {
    final steps = <Object, JourneyStep>{};
    for (final event in events) {
      final key = event.type.isDelivery
          ? (event.type, event.reference, event.occurredAt)
          : event.id;
      final existing = steps[key];
      if (existing == null) {
        steps[key] = JourneyStep(event);
      } else {
        existing.ledgers.add(event.ledger);
      }
    }
    return steps.values.toList(growable: false);
  }
}
