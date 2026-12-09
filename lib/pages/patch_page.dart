import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PatchPage extends StatefulWidget {
  @override
  State<PatchPage> createState() => _PatchPageState();
}

class _PatchPageState extends State<PatchPage> {
  TextEditingController jobController = TextEditingController();

  String title = 'Ini Patch Page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Patch Page')),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: jobController,
              decoration: InputDecoration(labelText: 'Job'),
            ),
            ElevatedButton(
              onPressed: () async {
                String job = jobController.text;
                var respon = await http.patch(
                  Uri.parse('https://reqres.in/api/users/2'),
                  headers: {
                    'x-api-key': 'reqres_fee4483563f34cc48355a3c362855078',
                    'Content-Type': 'application/json',
                  },
                  body: '{"job": "$job"}',
                );
                // print(respon.body);
                var data = jsonDecode(respon.body);
                String jobData = data['job'];
                String updatedAt = data['updatedAt'];
                setState(() {
                  title = 'Job: $jobData, Created At: $updatedAt';
                });
              },
              child: Text('Patch Data'),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
