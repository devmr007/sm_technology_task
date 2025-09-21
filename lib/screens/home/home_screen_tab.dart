import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

class HomeScreenTab extends StatefulWidget {
  const HomeScreenTab({super.key});

  @override
  State<HomeScreenTab> createState() => _HomeScreenTabState();
}

class _HomeScreenTabState extends State<HomeScreenTab> {
  List products = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    product_list();
  }

  // ignore: non_constant_identifier_names
  Future<void> product_list() async {
    var response = await http.get(
      Uri.parse('https://api.restful-api.dev/objects'),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      setState(() {
        products = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final data = products[index];
          return InkWell(
            onTap: () {
              Fluttertoast.showToast(msg: '${data['name']}');
            },
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['name'],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("Color : ${data['data']?['color'] ?? 'Unknown'}"),
                      Text(
                        "Capacity : ${data['data']?['capacity'] ?? 'Unknown'}",
                      ),
                      Text('Price : ${data['data']?['price'] ?? 'Unknown'}'),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
