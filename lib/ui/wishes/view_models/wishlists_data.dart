import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_viewmodel.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the wishlists of the user with their wishes, once both are loaded.
/// A list loaded again in the background keeps its former content meanwhile.
final wishlistsDataProvider = Provider<AsyncValue<WishlistsData>>((ref) {
  final wishlistsAsync = ref.watch(wishlistViewModelProvider);
  final wishesAsync = ref.watch(wishViewModelProvider);

  final wishlists = wishlistsAsync.value;
  final wishes = wishesAsync.value;
  if (wishlists != null && wishes != null) {
    return AsyncData(
      WishlistsData(wishlists: wishlists, wishes: wishes, today: getToday()),
    );
  }

  final failedList = [
    wishlistsAsync,
    wishesAsync,
  ].where((list) => list.hasError).firstOrNull;
  if (failedList == null) return const AsyncLoading();

  return AsyncError(
    failedList.error!,
    failedList.stackTrace ?? StackTrace.empty,
  );
});

/// The wishlists of the user and their wishes.
class WishlistsData {
  WishlistsData({
    required List<Wishlist> wishlists,
    required this.wishes,
    required this.today,
  }) : wishlists = sortWishlists(wishlists, today: today);

  /// The wishlists in the order of the screen: see [sortWishlists].
  final List<Wishlist> wishlists;
  final List<Wish> wishes;
  final DateTime today;

  /// The wishlists whose occasion is to come, and the ones for the whole year.
  List<Wishlist> get currentWishlists {
    return wishlists.where((wishlist) => !isOver(wishlist)).toList();
  }

  /// The wishlists whose occasion is over.
  List<Wishlist> get pastWishlists => wishlists.where(isOver).toList();

  bool isOver(Wishlist wishlist) => wishlist.occasion?.isOver(today) ?? false;

  Wishlist? findWishlist(int? wishlistId) {
    return wishlists.where((wishlist) => wishlist.id == wishlistId).firstOrNull;
  }

  /// The wishes of a wishlist, in the order of their creation.
  List<Wish> wishesOf(int wishlistId) {
    return wishes.where((wish) => wish.wishlistId == wishlistId).toList();
  }
}

/// Sorts the wishlists: first the occasions to come, the closest first, then the wishlists for the
/// whole year, then the occasions that are over, the latest first.
List<Wishlist> sortWishlists(
  List<Wishlist> wishlists, {
  required DateTime today,
}) {
  int rankOf(Wishlist wishlist) {
    final occasion = wishlist.occasion;
    if (occasion == null) return 1;

    return occasion.isOver(today) ? 2 : 0;
  }

  int compare(Wishlist first, Wishlist second) {
    final rankComparison = rankOf(first).compareTo(rankOf(second));
    if (rankComparison != 0) return rankComparison;

    final dateComparison = _compareOccasionDays(first, second);
    final isPast = rankOf(first) == 2;

    return isPast ? -dateComparison : dateComparison;
  }

  return [...wishlists]..sort(compare);
}

/// Compares the days of two occasions. An occasion without date counts as the last day of its
/// year: it can happen until then. Two wishlists for the whole year keep their order of creation.
int _compareOccasionDays(Wishlist first, Wishlist second) {
  final firstDay = _occasionDayOf(first);
  final secondDay = _occasionDayOf(second);
  if (firstDay == null || secondDay == null) {
    return first.id.compareTo(second.id);
  }

  final dayComparison = firstDay.compareTo(secondDay);
  if (dayComparison != 0) return dayComparison;

  return first.id.compareTo(second.id);
}

DateTime? _occasionDayOf(Wishlist wishlist) {
  final occasion = wishlist.occasion;
  if (occasion == null) return null;

  return occasion.date ?? DateTime(occasion.year, 12, 31);
}
