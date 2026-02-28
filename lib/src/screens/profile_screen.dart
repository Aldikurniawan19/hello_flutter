import 'package:flutter/material.dart';
import '../models/student_model.dart';
import 'widgets/info_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = StudentModel(
      npm: '5230311013',
      name: 'Aldi Kurniawan',
      studyProgram: 'Sistem Informasi',
      infoRow: 'Jalan Sepaku Rimbo Bujang Tebo Jambi',
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kartu Mahasiswa'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      InfoRow(
                        label: 'Nama Lengkap',
                        value: student.name,
                        icon: Icons.badge,
                      ),
                      const Divider(),
                      InfoRow(
                        label: 'NPM',
                        value: student.npm,
                        icon: Icons.numbers,
                      ),
                      const Divider(),
                      InfoRow(
                        label: 'Program Studi',
                        value: student.studyProgram,
                        icon: Icons.school,
                      ),
                      const Divider(),
                      InfoRow(
                        label: 'Alamat',
                        value: student.infoRow,
                        icon: Icons.home,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
