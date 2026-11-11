# Practice 10 Notes

## Level 1 — Event loop order

Predicted order:

A
C
B
6 students

Actual order:

A
C
fetchStudents #1
B
6 students

The Future did not block the main thread. The app continued running and the delayed callbacks completed later.

## Level 2 — setState after dispose

When the mounted checks were removed and the screen was closed before the request finished, the console showed:

setState() called after dispose()

The fix is to check mounted after await before calling setState.

## Level 5 — Unhandled Future error

When save was called without await and without try/catch, the console showed an Unhandled Exception.

The screen could close even when the save failed.

The correct version awaits the Future, catches StateError, checks context.mounted, shows the error with SnackBar, and pops only on success.

## Level 4 — Countdown observations

### StreamBuilder

When leaving the screen during the countdown, the stream stopped without manually calling cancel.

StreamBuilder manages the subscription and cancels it when the widget is disposed.

### Manual StreamSubscription

With _subscription.cancel() in dispose, leaving the screen stopped the countdown.

Without cancel(), the stream kept ticking after the screen was closed and could cause:

setState() called after dispose()

This is why a manual StreamSubscription must be cancelled in dispose.