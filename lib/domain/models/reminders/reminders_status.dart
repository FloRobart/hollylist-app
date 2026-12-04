/// Whether this device reminds the user of the events.
enum RemindersStatus {
  /// This device cannot show notifications, or the server sends none to the browsers.
  unsupported,

  /// The user has not enabled the reminders on this device.
  disabled,

  /// The user has enabled the reminders on this device.
  enabled,

  /// The user refused the notifications: only the settings of the device can allow them again.
  blocked,
}
