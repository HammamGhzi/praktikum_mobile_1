import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PutPage extends StatefulWidget {
  @override
  State<PutPage> createState() => _PutPageState();
}

class _PutPageState extends State<PutPage> {
  TextEditingController nameController = TextEditingController();

  TextEditingController jobController = TextEditingController();

  String title = 'Ini Put Page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Put Page')),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: jobController,
              decoration: InputDecoration(labelText: 'Job'),
            ),
            ElevatedButton(
              onPressed: () async {
                String name = nameController.text;
                String job = jobController.text;
                var respon = await http.put(
                  Uri.parse('https://reqres.in/api/users/2'),
                  headers: {
                    'x-api-key': 'reqres_fee4483563f34cc48355a3c362855078',
                    'Content-Type': 'application/json',
                  },
                  body: '{"name": "$name", "job": "$job"}',
                );
                // print(respon.body);
                var data = jsonDecode(respon.body);
                String nama = data['name'];
                String jobData = data['job'];
                String updatedAt = data['updatedAt'];
                setState(() {
                  title = 'Nama: $nama, Job: $jobData,  Updated At: $updatedAt';
                });
              },
              child: Text('Put Data'),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
