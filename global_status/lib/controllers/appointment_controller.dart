import 'package:get/get.dart';
import '../models/appointment.dart';

class AppointmentController extends GetxController {
  var appointments = <Appointment>[].obs;

  void addAppointment(String name, String date) {
    appointments.add(Appointment(name: name, date: date));
  }

  void toggleConfirmation(int index) {
    appointments[index].confirmed = !appointments[index].confirmed;
    appointments.refresh();
  }

  void deleteAppointment(int index) {
    appointments.removeAt(index);
  }

  int get confirmedCount => appointments.where((a) => a.confirmed).length;
}
