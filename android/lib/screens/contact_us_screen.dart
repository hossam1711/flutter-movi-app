import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  final String email = 'tasneem.ar.work@gmail.com';
  final String phone = '+201030354268';

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Movie App Support&body=Hello, I need help with...',
    );
    await launchUrl(emailUri, mode: LaunchMode.externalApplication);
  }

  Future<void> _makePhoneCall() async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phone);
    await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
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
            const Text('Need help or have a question?'),
            const SizedBox(height: 30),

            // Phone
            ElevatedButton.icon(
              onPressed: _makePhoneCall,
              icon: const Icon(Icons.call),
              label: const Text('Call Now'),
            ),
            const SizedBox(height: 20),

            // Email
            ElevatedButton.icon(
              onPressed: _launchEmail,
              icon: const Icon(Icons.email),
              label: const Text('Send Email'),
            ),
          ],
        ),
      ),
    );
  }
}
