import 'package:dio/dio.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';

/* Errors of a shared wishlist: the relatives must understand what to do, without a session to
   renew nor a list of their own to reload */

/// Whether the server says this link shares no wishlist: it never did, or its owner replaced it.
bool isLinkNotWorking(Object error) {
  return _statusCodeOf(error) == 404;
}

/// Whether another relative has just reserved the wish.
bool isAlreadyReserved(Object error) {
  return _statusCodeOf(error) == 409;
}

/// Explains why a reservation, or its cancellation, failed.
String describeReservationError(Object error) {
  if (isAlreadyReserved(error)) {
    return 'Un autre proche vient de réserver ce cadeau.';
  }
  if (isLinkNotWorking(error)) {
    return 'Ce cadeau n\'est plus dans la liste. Tirez la page vers le bas pour la recharger.';
  }

  return describeError(error);
}

int? _statusCodeOf(Object error) {
  return error is DioException ? error.response?.statusCode : null;
}
