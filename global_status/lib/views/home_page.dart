import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/appointment_controller.dart';
import 'appointments_page.dart';

class HomePage extends StatelessWidget {
  final controller = Get.put(AppointmentController());

  final nameController = TextEditingController();
  final dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reserva de Citas"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: dateController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Fecha",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.calendar_today),
              ),
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2100),
                );

                if (pickedDate != null) {
                  dateController.text =
                      "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                }
              },
            ),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (nameController.text.isNotEmpty &&
                      dateController.text.isNotEmpty) {
                    controller.addAppointment(
                      nameController.text,
                      dateController.text,
                    );

                    nameController.clear();
                    dateController.clear();

                    Get.snackbar(
                      "Éxito",
                      "Cita agregada correctamente",
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                },
                child: Text("Agregar Cita"),
              ),
            ),

            SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Get.to(() => AppointmentsPage());
                },
                child: Text("Ver Todas las Citas"),
              ),
            ),

            SizedBox(height: 30),

            // 🔥 CONTADOR DE CITAS CONFIRMADAS
            Obx(
              () => Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      "Citas Confirmadas",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "${controller.confirmedCount}",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
