import '../models/shift_model.dart';

class ScheduleRepository {
  List<ShiftModel> getShifts() {
    return [
      ShiftModel(
        id: 'gb_1',
        type: 'guest_buffet',
        mealName: 'Break Fast',
        prepTimeStart: '6:00 AM',
        prepTimeEnd: '8:00 AM',
        serveTimeStart: '8:30 AM',
        serveTimeEnd: '11:00 AM',
        serveLocation: 'Live Counter',
        employees: [
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
        ],
      ),
      ShiftModel(
        id: 'gb_2',
        type: 'guest_buffet',
        mealName: 'Lunch',
        prepTimeStart: '10:00 AM',
        prepTimeEnd: '12:00 PM',
        serveTimeStart: '12:30 PM',
        serveTimeEnd: '2:00 PM',
        serveLocation: 'Live Counter',
        employees: [
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
        ],
      ),
      ShiftModel(
        id: 'ed_1',
        type: 'event_dates',
        mealName: 'Break Fast',
        prepTimeStart: '6:00 AM',
        prepTimeEnd: '8:00 AM',
        serveTimeStart: '8:00 AM',
        serveTimeEnd: '12:00 PM',
        eventName: 'Event Name I',
        employees: [
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
        ],
      ),
      ShiftModel(
        id: 'ed_2',
        type: 'event_dates',
        mealName: 'Lunch',
        prepTimeStart: '11:00 AM',
        prepTimeEnd: '1:00 PM',
        serveTimeStart: '1:00 PM',
        serveTimeEnd: '3:00 PM',
        eventName: 'Event Name II',
        employees: [
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
          const EmployeeShift(
            duration: '3:45/8hour',
            name: 'Rajeev Singh',
            role: 'Head Chef',
          ),
        ],
      ),
    ];
  }

  List<String> getTimeSlots() {
    return ['6am', '7am', '8am', '9pm', '10am', '11am', '12pm'];
  }
}
