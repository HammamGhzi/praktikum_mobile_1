
import 'package:crud_flutter/pages/delete_page.dart';
import 'package:crud_flutter/pages/get_page.dart';
import 'package:crud_flutter/pages/home_page.dart';
import 'package:crud_flutter/pages/patch_page.dart';
import 'package:crud_flutter/pages/post_page.dart';
import 'package:crud_flutter/pages/put_page.dart';
import 'package:flutter/material.dart';
import 'package:crud_flutter/pages/kontak_list.dart';
void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (context) => HomePage(),
        '/getpage': (context) => GetPage(),
        '/postpage': (context) => PostPage(),
        '/putpage': (context) => PutPage(),
        '/patchpage': (context) => PatchPage(),
        '/deletepage': (context) => DeletePage(),
        '/contactlist': (context) => ContactListPage(),
      },
      initialRoute: '/',
    );
  }
}