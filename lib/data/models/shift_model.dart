class ShiftModel {
  final String id;
  final String type; // 'guest_buffet' | 'event_dates'
  final String mealName; // 'Break Fast' | 'Lunch' | 'Dinner'
  final String prepTimeStart;
  final String prepTimeEnd;
  final String serveTimeStart;
  final String serveTimeEnd;
  final String? serveLocation; // 'Live Counter' | null
  final String? eventName;
  final List<EmployeeShift> employees;

  const ShiftModel({
    required this.id,
    required this.type,
    required this.mealName,
    required this.prepTimeStart,
    required this.prepTimeEnd,
    required this.serveTimeStart,
    required this.serveTimeEnd,
    this.serveLocation,
    this.eventName,
    this.employees = const [],
  });
}

class EmployeeShift {
  final String duration; // e.g. '3:45/8hour'
  final String name;
  final String role; // 'Head Chef' | 'Sous Chef' | 'Line Chef'

  const EmployeeShift({
    required this.duration,
    required this.name,
    required this.role,
  });
}
