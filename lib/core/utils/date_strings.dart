import 'package:intl/intl.dart';

class DateString {
  static String timeString(String date) {
// ...

// Assuming you have a DateTime object `serverDate` received from the server
    DateTime serverDate =
        DateTime.parse(date); // Replace with the actual date from the server

// Get the current date
    DateTime now = DateTime.now();

// Check if the server date is today
    bool isToday = serverDate.year == now.year &&
        serverDate.month == now.month &&
        serverDate.day == now.day;

// Create a DateFormat object with the desired pattern
    DateFormat formatter = DateFormat('h:mm a'); // 12:09 PM

// Format the DateTime object
    String formattedTime = formatter.format(serverDate);

// Display "Today @ [time]" if the server date is today, otherwise show the full date
    String displayText = isToday
        ? 'Today @ $formattedTime'
        : '${DateFormat('MMMMd').format(serverDate)} @ $formattedTime'; // April 25 @ 12:09 PM

// Use the displayText in your UI
    return displayText;
  }

  static String getDurationLeft(String eventDateString) {
    try {
      // Parse the event date string into a DateTime object
      final eventDate = DateTime.parse(eventDateString);

      // Get the current date and time
      final now = DateTime.now();

      // Calculate the duration between now and the event date
      final duration = eventDate.difference(now);

      // If the event date is in the past, return a message indicating that it has already passed
      if (duration.isNegative) {
        return 'Poll has ended';
      }

      // Calculate the remaining days, hours, and minutes
      final remainingDays = duration.inDays;
      final remainingHours = duration.inHours.remainder(24);
      final remainingMinutes = duration.inMinutes.remainder(60);

      // Construct the duration string
      final durationParts = [
        if (remainingDays > 0)
          '$remainingDays day${remainingDays > 1 ? 's' : ''} remaining'
       else if (remainingHours > 0)
          '$remainingHours hour${remainingHours > 1 ? 's' : ''} remaining'
        else if (remainingMinutes > 0)
          '$remainingMinutes minute${remainingMinutes > 1 ? 's' : ''} remaining',
      ];

      // If there are no remaining days, hours, or minutes, return a message indicating that the event is about to start
      if (durationParts.isEmpty) {
        return 'Poll has\'nt yet started';
      }

      // Join the duration parts with commas and return the duration string
      return durationParts.join(', ');
    } catch (e) {
      print('Error parsing date: $e');
      return 'Invalid date format';
    }
  }
}
