import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'products_model.dart';

class ProduskPage extends StatefulWidget {
  const ProduskPage({super.key});

  String? get image => null;

  String? get title => null;

  String? get description => null;

  get rating => null;

  get price => null;

  @override
  State<ProduskPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProduskPage> {
  List<ProduskPage> products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getProducts();
  }Future<void> getProducts() async {
    try {final response = await http.get(
      Uri.parse("https://dummyjson.com/products"),
    );


    print("Status Code: ${response.statusCode}");
    print("Body: ${response.body}");

    if (response.statusCode == 200) {
      final List json = jsonDecode(response.body);

      setState(() {
        products = json.map((e) => 'ProduskPage.fromJson').cast<ProduskPage>().toList();
        isLoading = false;
      });

      print("Products soni: ${products.length}");
    } else {
      print("Server Error");
    }
    } catch (e, s) {
      print("Xato: $e");
      print(s);

      setState(() {
        isLoading = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Products"),
        centerTitle: true,
      ),
      body: isLoading
          ?  Center(
        child: CircularProgressIndicator(),
      )
          : ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            margin:  EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            elevation: 4,
            child: Padding(
              padding:  EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    product.image ?? "",
                    width: 90,
                    height: 90,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return  Icon(
                        Icons.image,
                        size: 90,
                      );
                    },
                  ),

                   SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title ?? "",
                          style:  TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),

                         SizedBox(height: 8),

                        Text(
                          product.description ?? "",
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),

                         SizedBox(height: 10),
                        Row(
                          children: [
                             Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 18,
                            ),
                             SizedBox(width: 5),
                            Text(
                              "${product.rating?.rate ?? 0}",
                            ),
                             Spacer(),
                            Text(
                              "\$${product.price}",
                              style:  TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}