/// The types of events, with their label shown to the user.
enum EventType {
  birthday('birthday', 'Anniversaire', isFromCalendar: true),
  christmas('christmas', 'Noël', isFromCalendar: true),
  valentinesDay('valentines_day', 'Saint-Valentin', isFromCalendar: true),
  easter('easter', 'Pâques', isFromCalendar: true),
  grandmothersDay(
    'grandmothers_day',
    'Fête des grands-mères',
    isFromCalendar: true,
  ),
  mothersDay('mothers_day', 'Fête des mères', isFromCalendar: true),
  fathersDay('fathers_day', 'Fête des pères', isFromCalendar: true),
  grandfathersDay(
    'grandfathers_day',
    'Fête des grands-pères',
    isFromCalendar: true,
  ),
  nameDay('name_day', 'Fête du prénom', isUsuallyYearly: true),
  weddingAnniversary(
    'wedding_anniversary',
    'Anniversaire de mariage',
    isUsuallyYearly: true,
  ),
  wedding('wedding', 'Mariage'),
  birth('birth', 'Naissance'),
  baptism('baptism', 'Baptême'),
  housewarming('housewarming', 'Crémaillère'),
  graduation('graduation', 'Diplôme'),
  retirement('retirement', 'Départ à la retraite'),
  party('party', 'Fête, soirée'),
  other('other', 'Autre événement');

  const EventType(
    this.apiName,
    this.label, {
    this.isFromCalendar = false,
    bool isUsuallyYearly = false,
  }) : isUsuallyYearly = isUsuallyYearly || isFromCalendar;

  /// The name of the type for the API.
  final String apiName;

  final String label;

  /// The API finds the date by itself, every year: in the calendar, or in the date of birth of
  /// each person. A user has at most one event of such a type.
  final bool isFromCalendar;

  /// Comes back every year, unless the user says otherwise.
  final bool isUsuallyYearly;

  /// The calendar alone gives its date, every year: Christmas, Easter... A birthday is not one of
  /// them: its date depends on the person.
  bool get isDatedByCalendar => isFromCalendar && this != EventType.birthday;

  /// Finds a type from its name for the API. A type that this version of the application does
  /// not know yet is shown as another event, instead of hiding every event.
  static EventType fromApiName(String apiName) {
    return values.firstWhere(
      (type) => type.apiName == apiName,
      orElse: () => EventType.other,
    );
  }
}
