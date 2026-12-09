import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PostPage extends StatefulWidget {
  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  TextEditingController nameController = TextEditingController();

  TextEditingController jobController = TextEditingController();

  String title = 'Ini Post Page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Post Page')),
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
                var respon = await http.post(
                  Uri.parse('https://reqres.in/api/users'),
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
                String idData = data['id'];
                String createdAt = data['createdAt'];
                setState(() {
                  title =
                      'Nama: $nama, Job: $jobData, ID: $idData, Created At: $createdAt';
                });
              },
              child: Text('Post Data'),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
