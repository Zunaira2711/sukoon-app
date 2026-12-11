
abstract class Clock {
  DateTime now();
}

/// The real clock, used when the app runs.
class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}



class FixedClock implements Clock {
  FixedClock(this.fixed);

  DateTime fixed;

  @override
  DateTime now() => fixed;
}