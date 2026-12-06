import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository.dart';
import 'package:hollylist_app/data/repositories/wishlists/wishlist_repository.dart';
import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_share.dart';
import 'package:hollylist_app/ui/wishes/view_models/share_link.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_share_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_auth_manager.dart';

const MethodChannel _shareChannel = MethodChannel(
  'fr.florobart.hollylist/share',
);

const String _createdShareToken = 'q3Xv9dK2pL0sT8wYbN4mZ1cR7eF6gH5jA2uI9oP3kQx';

const Wishlist _notSharedWishlist = Wishlist(
  id: 1,
  name: 'Noël',
  occasion: null,
  shareToken: null,
  shareExpiresOn: null,
);

const Wishlist _sharedWishlist = Wishlist(
  id: 1,
  name: 'Noël',
  occasion: null,
  shareToken: _createdShareToken,
  shareExpiresOn: null,
);

/// The wishlists of the user, without any server.
class _FakeWishlistRepository implements WishlistRepository {
  @override
  Future<List<Wishlist>> getWishlists() async => [_notSharedWishlist];

  @override
  Future<Wishlist> addWishlist(WishlistUpsert wishlist) {
    throw UnimplementedError();
  }

  @override
  Future<Wishlist> updateWishlist(int id, WishlistUpsert wishlist) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteWishlist(int id) => throw UnimplementedError();
}

/// Creates the links without any server, always with the same token.
class _FakeWishlistShareRepository implements WishlistShareRepository {
  @override
  Future<WishlistShare> createShare(
    int wishlistId, {
    DateTime? expiresOn,
  }) async {
    return WishlistShare(
      wishlistId: wishlistId,
      token: _createdShareToken,
      expiresOn: expiresOn,
    );
  }

  @override
  Future<WishlistShare> updateShareExpiry(
    int wishlistId, {
    DateTime? expiresOn,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteShare(int wishlistId) => throw UnimplementedError();
}

/// Records the texts sent to the share menu of Android.
List<String> recordSharedTexts(WidgetTester tester) {
  final sharedTexts = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    _shareChannel,
    (call) async {
      final arguments = call.arguments as Map<Object?, Object?>;
      sharedTexts.add(arguments['text']! as String);
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      _shareChannel,
      null,
    ),
  );

  return sharedTexts;
}

/// Shows the card of a wishlist, and gives back the texts copied by the application.
Future<List<String>> pumpShareCard(
  WidgetTester tester, {
  required Wishlist wishlist,
}) async {
  final copiedTexts = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'Clipboard.setData') {
        final arguments = call.arguments as Map<Object?, Object?>;
        copiedTexts.add(arguments['text']! as String);
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );

  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      authNotifierProvider.overrideWith(
        () => FakeAuthManager(AuthStatus.authenticated),
      ),
      wishlistRepositoryProvider.overrideWithValue(_FakeWishlistRepository()),
      wishlistShareRepositoryProvider.overrideWithValue(
        _FakeWishlistShareRepository(),
      ),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: WishlistShareCard(
              wishlist: wishlist,
              today: DateTime(2026, 12, 6),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();

  return copiedTexts;
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await AppConfig.load();
  });

  group('WishlistShareCard', () {
    testWidgets('Creates the link, then opens the share menu of Android', (
      tester,
    ) async {
      final sharedTexts = recordSharedTexts(tester);
      final copiedTexts = await pumpShareCard(
        tester,
        wishlist: _notSharedWishlist,
      );

      await tester.tap(find.text('Partager'));
      await tester.pumpAndSettle();

      expect(sharedTexts, hasLength(1));
      expect(sharedTexts.single, endsWith(buildShareLink(_createdShareToken)));
      expect(copiedTexts, isEmpty);
    });

    testWidgets('Creates the link, then copies it without a share menu', (
      tester,
    ) async {
      /* Like most browsers of computers */
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      final copiedTexts = await pumpShareCard(
        tester,
        wishlist: _notSharedWishlist,
      );

      await tester.tap(find.text('Partager'));
      await tester.pumpAndSettle();

      expect(copiedTexts, [buildShareLink(_createdShareToken)]);
      expect(find.text('Lien copié.'), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Opens the share menu of Android with the link', (
      tester,
    ) async {
      final sharedTexts = recordSharedTexts(tester);
      final copiedTexts = await pumpShareCard(
        tester,
        wishlist: _sharedWishlist,
      );

      await tester.tap(find.text('Partager le lien'));
      await tester.pumpAndSettle();

      expect(sharedTexts, hasLength(1));
      expect(sharedTexts.single, endsWith(buildShareLink(_createdShareToken)));
      expect(copiedTexts, isEmpty);
    });

    testWidgets('Copies the link with its main button without a share menu', (
      tester,
    ) async {
      /* Like most browsers of computers */
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      final copiedTexts = await pumpShareCard(
        tester,
        wishlist: _sharedWishlist,
      );

      expect(find.text('Partager le lien'), findsNothing);

      await tester.tap(find.widgetWithText(FilledButton, 'Copier le lien'));
      await tester.pumpAndSettle();

      expect(copiedTexts, [buildShareLink(_createdShareToken)]);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Keeps the rare actions on the link in a menu', (tester) async {
      await pumpShareCard(tester, wishlist: _sharedWishlist);

      expect(find.text('Arrêter le partage'), findsNothing);

      await tester.tap(find.byTooltip('Autres actions sur le lien'));
      await tester.pumpAndSettle();

      expect(find.text('Voir comme un proche'), findsOneWidget);
      expect(find.text('Créer un nouveau lien'), findsOneWidget);
      expect(find.text('Arrêter le partage'), findsOneWidget);
    });
  });
}
