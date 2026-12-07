/// What the user chose for the code of the application, the same on every device.
enum AppLockChoice {
  /// The user has not chosen yet: the application asks for a code, which can be declined.
  notChosen,

  /// The user chose to open the application without a code.
  withoutCode,

  /// The user has a code, asked at each opening.
  withCode,
}
