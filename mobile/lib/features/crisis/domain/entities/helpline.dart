/// A phone number shown on the crisis screen.
class Helpline {
  const Helpline({required this.name, required this.number});

  final String name;
  final String number;
}

/// Kept inside the app, so the numbers show even with no internet.
/// Call both to check they still work before any real use.
const crisisHelplines = [
  Helpline(name: 'Umang Pakistan', number: '0311-7786264'),
  Helpline(name: 'National Helpline', number: '1166'),
];
