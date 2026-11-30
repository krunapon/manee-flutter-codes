import 'dart:async';

void main() {
  print('main() starts'); // sync code runs first

  Timer(
    const Duration(milliseconds: 2500), // run once after 2.5 s
    () => print('One-shot timer'),
  );
  final toCancel = Timer(
    const Duration(seconds: 3), // cancelled at tick 2
    () => print('Never prints'),
  );
  Timer.run(() => print('Timer.run()')); // runs right after main() ends

  Timer.periodic(const Duration(seconds: 1), (t) {
    // repeat every 1 s
    print('Tick ${t.tick}'); // tick = times fired
    if (t.tick == 2) toCancel.cancel(); // cancel the 3 s timer
    if (t.tick == 5) t.cancel(); // stop itself
  });

  print('main() ends'); // timers don't block
}
