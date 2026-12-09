import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DeletePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Delete Page')),
      body: Center(
        child: Column(
          children: [
            Text('Ini Delete Page'),
            ElevatedButton(
              onPressed: () async {
                var respon = await http.delete(
                  Uri.parse('https://reqres.in/api/users/2'),
                  headers: {
                    'x-api-key': 'reqres_fee4483563f34cc48355a3c362855078',
                  },
                );

                if (respon.statusCode == 204) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Data berhasil dihapus')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Gagal menghapus data')),
                  );
                }
              },
              child: Text('Delete Data'),
            ),
          ],
        ),
      ),
    );
  }
}
