import 'package:flutter/material.dart';

class ContactUs extends StatelessWidget {
  const ContactUs({Key? key}) : super(key: key);

  // body-only ContactUs page (no Scaffold/drawer)
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SizedBox(height: 8),
            Text('Get in Touch with Yeshua High School',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text(
                'Email:yeshuaschools@gmail.com\nPhone: 08133398748, 09054009743\nAddress: 7/9, Jide Sekoni Street, Saabo, Ojodu Berger.',
                style: TextStyle(fontSize: 16)),
            SizedBox(height: 400),
          ],
        ),
      ),
    );
  }
}
