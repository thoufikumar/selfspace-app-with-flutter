import 'package:flutter/material.dart';
import 'package:selfspace/widgets/app_bar.dart';
import 'package:selfspace/widgets/gratitude_card.dart';
import 'package:selfspace/widgets/recommendation_section.dart';
import 'package:url_launcher/url_launcher.dart'; // 1. Import the package

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  // 2. Create the function to launch the call
  void _launchSOSCall(BuildContext context) async {
    // KIRAN is a national mental health helpline by the Govt. of India.
    final Uri phoneNumber = Uri.parse('tel:1800-599-0019');

    if (await canLaunchUrl(phoneNumber)) {
      await launchUrl(phoneNumber);
    } else {
      // Show an error if the dialer can't be opened
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Could not open the dialer."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191937),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBarSection(),
              SizedBox(height: 24),
              GratefulnessCard(),
              SizedBox(height: 32),
              RecommendationsSection(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: const BottomNavBar(),

      // 3. Add the FloatingActionButton
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _launchSOSCall(context),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.sos_rounded),
        label: const Text(
          "SOS",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }
}