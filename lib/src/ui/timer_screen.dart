import 'dart:async';

import 'package:flutter/material.dart';

class TimerScreen extends StatefulWidget {
  @override
  _TimerScreenState createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  // bool isCreatedDate = true;
  bool isCreatedDate = false;

  late Timer _timer;
  int _timerValue = 10; // Initial timer value in seconds (2 minutes)
  int _delay = 0; // Delay in seconds
  bool _isIncreasing =
      false; // Flag to track timer mode (increasing or decreasing)
  bool _buttonPressed =
      false; // Tracks if the button was pressed within 2 minutes

  int _timerDuration = 10; // Initial timer value in seconds (2 minutes)
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  // Function to start the timer
  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_isIncreasing) {
          // Increase the delay timer when in increasing mode
          _delay++;
        } else {
          // Decrease the countdown timer when in decreasing mode
          if (_timerValue > 0) {
            _timerValue--;
          } else {
            // Switch to increasing mode when no button press in 2 minutes
            if (!_buttonPressed) {
              _isIncreasing = true;
            } else {
              // Reset timer to 2 minutes and clear the button press flag
              _timerValue = _timerDuration;
              _buttonPressed = false;
            }
          }
        }
      });
    });
  }

  // Function to handle button press
  void onButtonPress() {
    if (isCreatedDate) {
      setState(() {
        if (_isIncreasing) {
          // Reset the timer and stop the increasing mode
          _timerValue = _timerDuration - _delay;
          //   _delay = 0;
          _delay = _delay - 10;

          if (_delay <= 0) {
            _delay = 0;
            _isIncreasing = false;
          } else {
            _isIncreasing = true;
          }
          // _isIncreasing = false;
        } else {
          // Mark that the button was pressed
          _buttonPressed = true;
        }
      });
    } else {
      setState(() {
        if (_isIncreasing) {
          // Reset the timer and stop the increasing mode
          _timerValue = 10;
          _delay = 0;
          _isIncreasing = false;

          // _isIncreasing = false;
        } else {
          // Mark that the button was pressed
          _buttonPressed = true;
        }
      });
    }
  }

  // Format seconds into MM:SS
  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel the timer to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("2-Minute Timer")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display the formatted timer or delay

            Text(
              isCreatedDate
                  ? "It is from created date based"
                  : "It is from assign reply based",
              style: TextStyle(color: Colors.yellow, fontSize: 16),
            ),

            SizedBox(height: 20),

            Text(
              _isIncreasing
                  ? "Overdue: ${formatTime(_delay)}"
                  : "${formatTime(_timerValue)} Left",
              style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: _isIncreasing ? Colors.red : Colors.white),
            ),
            const SizedBox(height: 20),

            _buttonPressed
                ? const Text(
                    "Updated",
                    style: TextStyle(fontSize: 20, color: Colors.green),
                  )
                : Text("Did not update",
                    style: TextStyle(fontSize: 20, color: Colors.red)),

            // Button to interact with the timer
            ElevatedButton(
              onPressed: onButtonPress,
              child: Text("Press Me tro reply"),
            ),
          ],
        ),
      ),
    );
  }
}
