import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/getpage');
              },
              child: const Text('Go to Get Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/postpage');
              },
              child: const Text('Go to Post Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/putpage');
              },
              child: const Text('Go to Put Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/patchpage');
              },
              child: const Text('Go to Patch Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/deletepage');
              },
              child: const Text('Go to Delete Page'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/contactlist');
              },
              child: const Text('Go to Contact List Page'),
            ),
          ],
        ),
      ),
    );
  }
}
