import 'package:flutter/material.dart';
import 'package:prak10/pages/map_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? alamatDipilih;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Pilih Alamat'),
                          IconButton(
                            icon: const Icon(Icons.map, color: Colors.blueAccent,),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MapPage(),
                                ),
                              );
                              if (result != null) {
                                setState(() {
                                  alamatDipilih = result;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                      alamatDipilih == null
                      ? const Text('Tidak ada alamat yang dipilih')
                      : Text(alamatDipilih!)
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
