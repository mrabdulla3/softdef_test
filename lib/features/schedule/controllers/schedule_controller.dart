import 'package:get/get.dart';
import '../../../data/models/shift_model.dart';
import '../../../data/repositories/schedule_repository.dart';

class ScheduleController extends GetxController {
  final _repo = ScheduleRepository();

  final RxList<ShiftModel> shifts = <ShiftModel>[].obs;
  final RxList<String> timeSlots = <String>[].obs;
  final RxInt selectedTimeSlotIndex = 0.obs;
  final RxInt selectedBottomNavIndex = 3.obs; // Kitchen Operation tab

  // Filter: 'guest_buffet' | 'event_dates' | 'all'
  final RxString activeSection = 'all'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  void _loadData() {
    shifts.assignAll(_repo.getShifts());
    timeSlots.assignAll(_repo.getTimeSlots());
  }

  void selectTimeSlot(int index) {
    selectedTimeSlotIndex.value = index;
  }

  void selectBottomNav(int index) {
    selectedBottomNavIndex.value = index;
    switch (index) {
      case 0:
        Get.offAllNamed('/dashboard');
        break;
      case 3:
        // already here
        break;
    }
  }

  List<ShiftModel> get guestBuffetShifts =>
      shifts.where((s) => s.type == 'guest_buffet').toList();

  List<ShiftModel> get eventDateShifts =>
      shifts.where((s) => s.type == 'event_dates').toList();
}
