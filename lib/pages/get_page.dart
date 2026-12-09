import 'dart:convert';

import 'package:crud_flutter/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GetPage extends StatefulWidget {
  @override
  State<GetPage> createState() => _GetPageState();
}

class _GetPageState extends State<GetPage> {
  String title = 'Ini Get Page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Get Page')),
      body: Center(
        child: Column(
          children: [
            Text(title),
            ElevatedButton(
              onPressed: () async {
                var respon = await http.get(
                  Uri.parse('https://reqres.in/api/users/2'),
                  headers: {
                    'x-api-key': 'reqres_fee4483563f34cc48355a3c362855078',
                  },
                );
                print(respon.body);
                var json = jsonDecode(respon.body);
                UserModel user = UserModel.fromJson(json['data']);
                print('User: ${user.firstName} ${user.lastName}, Email: ${user.email}');
                setState(() {
                  title = 'Nama: ${user.firstName} ${user.lastName}, Email: ${user.email}';
                });
              },
              child: Text('Get Data'),
            ),
          ],
        ),
      ),
    );
  }
}
