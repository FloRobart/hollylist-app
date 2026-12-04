import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/repositories/shared_wishlists/shared_wishlist_repository.dart';
import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository.dart';
import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wishlist.dart';
import 'package:hollylist_app/ui/shared_wishlists/widgets/shared_wishlist_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_auth_manager.dart';

const String _shareToken = 'q3Xv9dK2pL0sT8wYbN4mZ1cR7eF6gH5jA2uI9oP3kQx';

const SharedWish _reservedWish = SharedWish(
  id: 1,
  name: 'Vélo',
  description: null,
  price: 0,
  link: null,
  isReserved: true,
  reservedBy: 'Mamie',
  isReservedByMe: false,
);

const SharedWish _freeWish = SharedWish(
  id: 2,
  name: 'Livre',
  description: null,
  price: 0,
  link: null,
  isReserved: false,
  reservedBy: null,
  isReservedByMe: false,
);

/// A shared wishlist without any server: the reserved wish first, as its owner created it.
class _FakeSharedWishlistRepository implements SharedWishlistRepository {
  @override
  Future<SharedWishlist> getSharedWishlist(String shareToken) async {
    return const SharedWishlist(
      ownerName: 'Alice',
      wishes: [_reservedWish, _freeWish],
    );
  }

  @override
  Future<SharedWish> reserveWish(
    String shareToken,
    int wishId, {
    required String? reservedBy,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<SharedWish> cancelReservation(String shareToken, int wishId) {
    throw UnimplementedError();
  }
}

/// The link of the logged in user, without any server.
class _FakeWishlistShareRepository implements WishlistShareRepository {
  _FakeWishlistShareRepository(this.ownShareToken);

  final String? ownShareToken;

  @override
  Future<String?> getShareToken() async => ownShareToken;

  @override
  Future<String> createShareToken() => throw UnimplementedError();

  @override
  Future<void> deleteShare() => throw UnimplementedError();
}

/// Shows the shared wishlist, for a relative or for its owner.
Future<void> pumpBody(
  WidgetTester tester, {
  required AuthStatus authStatus,
  String? ownShareToken,
}) async {
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      authNotifierProvider.overrideWith(() => FakeAuthManager(authStatus)),
      sharedWishlistRepositoryProvider.overrideWithValue(
        _FakeSharedWishlistRepository(),
      ),
      wishlistShareRepositoryProvider.overrideWithValue(
        _FakeWishlistShareRepository(ownShareToken),
      ),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: SharedWishlistBody(shareToken: _shareToken),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await AppConfig.load();
  });

  group('SharedWishlistBody', () {
    testWidgets('Invites a relative to create its own list', (tester) async {
      await pumpBody(tester, authStatus: AuthStatus.unauthenticated);

      expect(find.textContaining('partager votre liste'), findsOneWidget);
      expect(find.textContaining('Créer ma liste'), findsOneWidget);
    });

    testWidgets('Does not invite the owner, who already has its list', (
      tester,
    ) async {
      await pumpBody(
        tester,
        authStatus: AuthStatus.authenticated,
        ownShareToken: _shareToken,
      );

      expect(find.textContaining('Créer ma liste'), findsNothing);
    });

    testWidgets(
      'Shows a relative the free wishes first, and who reserved the others',
      (tester) async {
        await pumpBody(tester, authStatus: AuthStatus.unauthenticated);

        expect(find.text('La liste d\'envies d\'Alice'), findsOneWidget);
        expect(find.text('Déjà réservé par Mamie'), findsOneWidget);
        expect(
          tester.getTopLeft(find.text('Livre')).dy,
          lessThan(tester.getTopLeft(find.text('Vélo')).dy),
        );
      },
    );

    testWidgets(
      'Treats a logged in user who opens the link of another one as a relative',
      (tester) async {
        await pumpBody(
          tester,
          authStatus: AuthStatus.authenticated,
          ownShareToken: 'Zp4Lk8sQ2wE6rT0yU3iO7pA1sD5fG9hJ2kL6zX0cV4b',
        );

        expect(find.text('Déjà réservé par Mamie'), findsOneWidget);
        expect(find.textContaining('C\'est votre liste'), findsNothing);
      },
    );

    testWidgets(
      'Hides the reservations from the owner who opens its own link, in its own order',
      (tester) async {
        await pumpBody(
          tester,
          authStatus: AuthStatus.authenticated,
          ownShareToken: _shareToken,
        );

        expect(find.textContaining('C\'est votre liste'), findsOneWidget);
        expect(find.textContaining('Mamie'), findsNothing);
        expect(find.text('Je l\'offre'), findsNothing);
        expect(
          tester.getTopLeft(find.text('Vélo')).dy,
          lessThan(tester.getTopLeft(find.text('Livre')).dy),
        );
      },
    );
  });
}
