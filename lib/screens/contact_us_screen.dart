import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  final String email = 'tasneem.ar.work@gmail.com';
  final String phone = '+201030354268';

  Future<void> _openWhatsApp() async {
    final whatsappPhone = phone.replaceAll('+', '');
    final urls = [
      "whatsapp://send?phone=$whatsappPhone&text=Hello! I need help with the Movie App.",
      "https://wa.me/$whatsappPhone?text=Hello! I need help with the Movie App.",
    ];

    for (var url in urls) {
      try {
        if (await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) break;
      } catch (_) {}
    }
  }

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Movie App Support&body=Hello, I need help with...',
    );

    try {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact Us')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.support_agent, size: 80, color: Colors.blueAccent),
            const SizedBox(height: 20),
            const Text(
              'Need help or have a question?',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: _openWhatsApp,
              icon: const Icon(Icons.chat),
              label: const Text('Chat on WhatsApp'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _launchEmail,
              icon: const Icon(Icons.email),
              label: const Text('Send Email'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}