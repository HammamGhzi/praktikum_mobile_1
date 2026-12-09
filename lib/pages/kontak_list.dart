import 'dart:convert';

import 'package:crud_flutter/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ContactListPage extends StatelessWidget {
  List<UserModel> contacts = [];

  Future<List<UserModel>> getAll() async {
    var respon = await http.get(
      Uri.parse('https://reqres.in/api/users'),
      headers: {
        'x-api-key': 'reqres_fee4483563f34cc48355a3c362855078',
      },
    );
    print(respon.body);
    var json = jsonDecode(respon.body);
    List<UserModel> users = (json['data'] as List)
        .map((item) => UserModel.fromJson(item))
        .toList();
    print('Total contacts: ${users.length}');
    for (var user in users) {
      print('- ${user.firstName} ${user.lastName} | ${user.email}');
    }
    return users;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact List'),
      ),
      body: Center(
        child: FutureBuilder<List<UserModel>>(
          future: getAll(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              List<UserModel> users = snapshot.data!;
              return ListView.builder(
                shrinkWrap: true,
                itemCount: users.length,
                itemBuilder: (context, index) {
                  UserModel user = users[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(user.firstName[0]),
                    ),
                    title: Text('${user.firstName} ${user.lastName}'),
                    subtitle: Text(user.email),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
