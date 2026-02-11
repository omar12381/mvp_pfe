import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker_web/image_picker_web.dart';
import '../services/incident_service.dart';
import '../screens/login_screen.dart';

class IncidentScreen extends StatefulWidget {
  @override
  State<IncidentScreen> createState() => _IncidentScreenState();
}

class _IncidentScreenState extends State<IncidentScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  Uint8List? imageBytes;
  String? imageName;

  Future<void> pickImage() async {
    final media = await ImagePickerWeb.getImageAsBytes();
    if (media != null) {
      setState(() {
        imageBytes = media;
        imageName = "incident.jpg"; // nom générique
      });
    }
  }

  void submit() async {
    final status = await IncidentService.createIncident(
      title: titleController.text,
      description: descriptionController.text,
      imageBytes: imageBytes,
      imageName: imageName,
    );

    if (status == 401) {
    // Token invalide ou expiré → retour login
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
    return;
  }

  if (status == 200) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Incident créé")),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Erreur serveur ($status)")),
    );
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Incident")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(labelText: "Description"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: pickImage,
              child: Text("Pick image"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: submit,
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
