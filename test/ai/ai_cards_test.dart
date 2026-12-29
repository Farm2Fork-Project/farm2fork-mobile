import 'dart:typed_data';
import 'dart:async';

import 'package:farm2fork_mobile/core/localization/generated/app_localizations.dart';
import 'package:farm2fork_mobile/features/ai/data/models/ai_models.dart';
import 'package:farm2fork_mobile/features/ai/data/repositories/ai_repository.dart';
import 'package:farm2fork_mobile/features/ai/data/repositories/ai_repository_provider.dart';
import 'package:farm2fork_mobile/features/ai/presentation/widgets/price_suggestion_card.dart';
import 'package:farm2fork_mobile/features/ai/presentation/widgets/quality_check_card.dart';
import 'package:farm2fork_mobile/features/marketplace/data/models/product.dart';
import 'package:farm2fork_mobile/features/marketplace/data/models/product_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

class _Repo implements AiRepository {
  _Repo({this.quality, this.priceError, this.pending});

  final Completer<QualityCheck>? pending;

  final QualityCheck? quality;
  final AiErrorKind? priceError;
  GradableCrop? gradedCrop;

  @override
  Future<AiStatus> status() async =>
      const AiStatus(available: true, qualityModel: AiModelStatus.untrained);

  @override
  Future<PriceSuggestion> suggestPrice({
    required String productName,
    required ProductCategory category,
    required ProductUnit unit,
    required QualityGrade grade,
  }) async {
    if (priceError != null) throw AiException(priceError!);
    return const PriceSuggestion(
      minPrice: 154,
      maxPrice: 352,
      unit: 'kg',
      currency: 'PKR',
      modelVersion: 'official-v1',
      commodity: 'Mango',
      observedOn: '2026-10-01',
      marketScope: 'Punjab',
      marketCount: 2,
      source: 'AMIS',
      sourceUrl: 'https://amis.pk/prices',
      predictionId: 'test-id',
    );
  }

  @override
  Future<QualityCheck> checkQuality({
    required List<int> bytes,
    required String filename,
    required String mimeType,
    required GradableCrop crop,
  }) async {
    gradedCrop = crop;
    return pending == null ? quality! : await pending!.future;
  }
}

Future<void> _pump(WidgetTester tester, _Repo repo, Widget child) async {
  tester.view.physicalSize = const Size(360, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [aiRepositoryProvider.overrideWithValue(repo)],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, _) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SingleChildScrollView(child: child)),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<XFile?> _fakePhoto(ImageSource _) async =>
    XFile.fromData(Uint8List.fromList([1, 2, 3]), name: 'mango.jpg');

void main() {
  testWidgets(
    'price card labels historical wholesale provenance and applies the midpoint',
    (tester) async {
      double? applied;
      await _pump(
        tester,
        _Repo(),
        PriceSuggestionCard(
          productName: 'Chaunsa Mangoes',
          category: ProductCategory.fruits,
          unit: ProductUnit.kg,
          grade: QualityGrade.a,
          unitLabel: 'kg',
          onApply: (price) => applied = price,
        ),
      );

      await tester.tap(find.text('Suggest a price'));
      await tester.pumpAndSettle();

      expect(find.text('Rs 154 – 352 per kg'), findsOneWidget);
      expect(
        find.textContaining('not a farm-gate or live price'),
        findsOneWidget,
      );
      await tester.tap(find.text('Use Rs 253'));
      expect(applied, 253);
    },
  );

  testWidgets('price card explains a missing rule', (tester) async {
    await _pump(
      tester,
      _Repo(priceError: AiErrorKind.noPriceRule),
      PriceSuggestionCard(
        productName: 'Eggs',
        category: ProductCategory.dairy,
        unit: ProductUnit.dozen,
        grade: QualityGrade.a,
        unitLabel: 'dozen',
        onApply: (_) {},
      ),
    );
    await tester.tap(find.text('Suggest a price'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('No official wholesale observation'),
      findsOneWidget,
    );
  });

  testWidgets(
    'quality card requires explicit crop and blocks preview recommendations',
    (tester) async {
      QualityGrade? applied;
      final repo = _Repo(
        quality: const QualityCheck(
          modelGrade: 'B',
          suggestedListingGrade: QualityGrade.b,
          confidence: 0.26,
          cropSupported: true,
          lowConfidence: true,
          modelStatus: AiModelStatus.untrained,
        ),
      );
      await _pump(
        tester,
        repo,
        QualityCheckCard(
          productName: 'Chaunsa Mango',
          onApplyGrade: (grade) => applied = grade,
          onChooseGrade: (_) {},
          pickPhoto: _fakePhoto,
        ),
      );

      expect(find.textContaining("isn't trained yet"), findsOneWidget);
      await tester.tap(find.text('Choose from gallery'));
      await tester.pumpAndSettle();
      expect(repo.gradedCrop, isNull);
      await tester.tap(find.byType(DropdownButtonFormField<GradableCrop>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mango').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose from gallery'));
      await tester.pumpAndSettle();

      expect(repo.gradedCrop, GradableCrop.mango);
      expect(find.text('Grade B · 26% confidence'), findsNothing);
      expect(find.textContaining('Preview only'), findsOneWidget);
      expect(find.text('Use grade B'), findsNothing);
      expect(find.textContaining('Retake a clear crop photo'), findsOneWidget);
      expect(applied, isNull);
    },
  );

  testWidgets('quality card asks for the crop and offers no grade for a D', (
    tester,
  ) async {
    final repo = _Repo(
      quality: const QualityCheck(
        modelGrade: 'D',
        suggestedListingGrade: null,
        confidence: 0.8,
        cropSupported: true,
        lowConfidence: false,
        modelStatus: AiModelStatus.trained,
        needsReview: false,
        photoSimilarity: 0.95,
      ),
    );
    await _pump(
      tester,
      repo,
      QualityCheckCard(
        productName: 'Fresh produce',
        onApplyGrade: (_) {},
        onChooseGrade: (_) {},
        pickPhoto: _fakePhoto,
      ),
    );

    await tester.tap(find.text('Take a photo'));
    await tester.pumpAndSettle();
    expect(find.text('Select the crop in the photo.'), findsOneWidget);
    expect(repo.gradedCrop, isNull);

    await tester.tap(find.byType(DropdownButtonFormField<GradableCrop>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rice').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Take a photo'));
    await tester.pumpAndSettle();

    expect(repo.gradedCrop, GradableCrop.rice);
    expect(find.textContaining('Below listing grades (D)'), findsOneWidget);
    expect(find.textContaining('Use grade'), findsNothing);
  });
  testWidgets('Other never picks a photo or calls grading', (tester) async {
    final repo = _Repo();
    var picks = 0;
    await _pump(
      tester,
      repo,
      QualityCheckCard(
        productName: 'Cotton',
        onApplyGrade: (_) {},
        onChooseGrade: (_) {},
        pickPhoto: (_) async {
          picks++;
          return _fakePhoto(ImageSource.gallery);
        },
      ),
    );
    await tester.tap(find.byType(DropdownButtonFormField<GradableCrop>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Other').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('AI grading is not available'), findsOneWidget);
    expect(find.text('Choose from gallery'), findsNothing);
    expect(picks, 0);
    expect(repo.gradedCrop, isNull);
  });

  testWidgets('crop change ignores an in-flight grade', (tester) async {
    final pending = Completer<QualityCheck>();
    final repo = _Repo(pending: pending);
    await _pump(
      tester,
      repo,
      QualityCheckCard(
        productName: 'Wheat',
        onApplyGrade: (_) {},
        onChooseGrade: (_) {},
        pickPhoto: _fakePhoto,
      ),
    );
    await tester.tap(find.byType(DropdownButtonFormField<GradableCrop>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wheat').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose from gallery'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(repo.gradedCrop, GradableCrop.wheat);
    await tester.tap(find.byType(DropdownButtonFormField<GradableCrop>));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Other').last);
    await tester.pumpAndSettle();
    pending.complete(
      const QualityCheck(
        modelGrade: 'A',
        suggestedListingGrade: QualityGrade.a,
        confidence: .9,
        cropSupported: true,
        lowConfidence: false,
        modelStatus: AiModelStatus.trained,
        needsReview: false,
        photoSimilarity: 0.95,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('confidence'), findsNothing);
    expect(find.text('Use grade A'), findsNothing);
  });
  testWidgets(
    'renaming the product clears a result and ignores pending grading',
    (tester) async {
      final pending = Completer<QualityCheck>();
      final repo = _Repo(pending: pending);
      final name = ValueNotifier('Wheat');
      addTearDown(name.dispose);
      await _pump(
        tester,
        repo,
        ValueListenableBuilder<String>(
          valueListenable: name,
          builder: (_, value, _) => QualityCheckCard(
            productName: value,
            onApplyGrade: (_) {},
            onChooseGrade: (_) {},
            pickPhoto: _fakePhoto,
          ),
        ),
      );
      await tester.tap(find.byType(DropdownButtonFormField<GradableCrop>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Wheat').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose from gallery'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      name.value = 'Mango';
      await tester.pumpAndSettle();
      pending.complete(
        const QualityCheck(
          modelGrade: 'A',
          suggestedListingGrade: QualityGrade.a,
          confidence: .9,
          cropSupported: true,
          lowConfidence: false,
          modelStatus: AiModelStatus.trained,
          needsReview: false,
          photoSimilarity: 0.95,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Use grade A'), findsNothing);
      expect(find.textContaining('Grade A'), findsNothing);
    },
  );

  testWidgets('choosing a replacement photo clears the prior suggestion', (
    tester,
  ) async {
    final repo = _Repo(
      quality: const QualityCheck(
        modelGrade: 'B',
        suggestedListingGrade: QualityGrade.b,
        confidence: .9,
        cropSupported: true,
        lowConfidence: false,
        modelStatus: AiModelStatus.trained,
        needsReview: false,
        photoSimilarity: 0.95,
      ),
    );
    final replacement = Completer<XFile?>();
    var picks = 0;
    var invalidations = 0;
    await _pump(
      tester,
      repo,
      QualityCheckCard(
        productName: 'Wheat',
        onApplyGrade: (_) {},
        onChooseGrade: (_) {},
        onInvalidateGrade: () => invalidations++,
        pickPhoto: (source) =>
            ++picks == 1 ? _fakePhoto(source) : replacement.future,
      ),
    );
    await tester.tap(find.byType(DropdownButtonFormField<GradableCrop>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wheat').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose from gallery'));
    await tester.pumpAndSettle();
    expect(find.text('Use grade B'), findsOneWidget);
    final before = invalidations;
    await tester.tap(find.text('Choose from gallery'));
    await tester.pump();
    expect(find.text('Use grade B'), findsNothing);
    expect(invalidations, before + 1);
    replacement.complete(null);
    await tester.pumpAndSettle();
  });

  Future<List<QualityGrade>> checkWheat(
    WidgetTester tester,
    QualityCheck quality,
  ) async {
    final chosen = <QualityGrade>[];
    await _pump(
      tester,
      _Repo(quality: quality),
      QualityCheckCard(
        productName: 'Wheat',
        onApplyGrade: (_) => fail('A manual choice is not an AI grade'),
        onChooseGrade: chosen.add,
        pickPhoto: _fakePhoto,
      ),
    );
    await tester.tap(find.byType(DropdownButtonFormField<GradableCrop>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wheat').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose from gallery'));
    await tester.pumpAndSettle();
    return chosen;
  }

  QualityCheck referred({
    String? reason,
    GradableCrop? seen,
    List<PhotoProblem> problems = const [],
  }) => QualityCheck(
    modelGrade: 'D',
    suggestedListingGrade: null,
    confidence: 0.8,
    cropSupported: true,
    lowConfidence: false,
    modelStatus: AiModelStatus.trained,
    reviewReason: reason,
    detectedCrop: seen,
    photoProblems: problems,
  );

  for (final (name, quality, expected) in [
    (
      'another crop',
      referred(reason: 'crop_mismatch', seen: GradableCrop.rice),
      ['looks like rice, not wheat'],
    ),
    (
      'no crop',
      referred(reason: 'crop_mismatch', seen: GradableCrop.other),
      ["couldn't recognise wheat"],
    ),
    (
      'photo problems',
      referred(
        reason: 'unfamiliar_photo',
        problems: [PhotoProblem.blurry, PhotoProblem.tooDark],
      ),
      ['photo is blurry', 'too dark'],
    ),
    (
      'an unsure model',
      referred(reason: 'low_confidence'),
      ["isn't sure enough"],
    ),
    (
      'an unfamiliar photo',
      referred(reason: 'unfamiliar_photo'),
      ["can't grade this kind of photo"],
    ),
  ]) {
    testWidgets('explains $name and offers the manual guide', (tester) async {
      await checkWheat(tester, quality);
      for (final text in expected) {
        expect(find.textContaining(text), findsOneWidget);
      }
      expect(find.textContaining('count 100 grains'), findsOneWidget);
      expect(find.textContaining('Below listing grades'), findsNothing);
    });
  }

  testWidgets('a grade from the guide is the farmer\'s own choice', (
    tester,
  ) async {
    final chosen = await checkWheat(tester, referred(reason: 'low_confidence'));
    expect(find.textContaining('Listing grade set'), findsNothing);
    await tester.ensureVisible(find.text('5 to 14'));
    await tester.tap(find.text('5 to 14'));
    await tester.pumpAndSettle();
    expect(chosen, [QualityGrade.b]);
    expect(find.text('Listing grade set to B.'), findsOneWidget);
  });
}
