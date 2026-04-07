import 'package:flutter/material.dart';

void main() {
  runApp (
    MaterialApp(
      // mengirim data ke contractor
      home: MyApp(name:"Teknik Informatika", year: 2026),
    )
  );
}

class MyApp extends StatelessWidget {
  // inisialisasi
  final String name;
  final int year;

  // constructor (tempat untuk menerima data)
  MyApp({required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text('Pertemuan 4'),
      ),
      body: NumberScreen()
    );
  }
}

class NumberScreen extends StatefulWidget {
  @override
  // membuat state
  _NumberScreenState createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
  String name = 'Produk 1';
  String photo = 'https://picsum.photos/id/237/200/300';
  int qty = 0;
  int price = 200000;

  @override
  Widget build(BuildContext context) {
    int total = qty * price;
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(name, style: TextStyle(fontWeight: .bold),),
                        Image.network(
                          photo,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          "Rp. $total",
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            setState(() {
                              if(qty > 0) {
                                qty--;
                              }
                            });
                          },
                          icon: Icon(Icons.remove),
                        ),

                        Text(qty.toString()),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              qty++;
                            });
                          },
                          icon: Icon(Icons.add),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}