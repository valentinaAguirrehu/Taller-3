import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/appointment_controller.dart';

class AppointmentsPage extends StatelessWidget {
  final controller = Get.find<AppointmentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Citas Reservadas"), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => controller.appointments.isEmpty
                  ? Center(
                      child: Text(
                        "No hay citas registradas",
                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: controller.appointments.length,
                      itemBuilder: (context, index) {
                        final appointment = controller.appointments[index];

                        return Card(
                          margin: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 5,
                          ),
                          child: ListTile(
                            title: Text(
                              appointment.name,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                decoration: appointment.confirmed
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: appointment.confirmed
                                    ? Colors.green
                                    : Colors.black,
                              ),
                            ),
                            subtitle: Text("Fecha: ${appointment.date}"),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: appointment.confirmed,
                                  onChanged: (_) =>
                                      controller.toggleConfirmation(index),
                                ),
                                IconButton(
                                  icon: Icon(Icons.delete, color: Colors.red),
                                  onPressed: () =>
                                      controller.deleteAppointment(index),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),

          Obx(
            () => Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              color: Colors.blue.shade100,
              child: Text(
                "Citas confirmadas: ${controller.confirmedCount}",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
