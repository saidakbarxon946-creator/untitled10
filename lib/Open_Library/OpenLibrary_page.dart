import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:untitled10/Open_Library/OpenLibrary_model.dart';

class OpenlibraryPage extends StatefulWidget {
  const OpenlibraryPage({super.key});

  @override
  State<OpenlibraryPage> createState() => _LibaryPageState();
}

class _LibaryPageState extends State<OpenlibraryPage> {
  late Future<List<Doc>> booksFuture;

  @override
  void initState() {
    super.initState();
    booksFuture = getApiNews();
  }

  Future<List<Doc>> getApiNews() async {
    final response = await http.get(
      Uri.parse("https://openlibrary.org/search.json?q=flutter"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data["docs"] as List)
          .map((e) => Doc.fromJson(e))
          .toList();
    } else {
      throw Exception("Ma'lumot yuklanmadi");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Open Library"),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Doc>>(
        future: booksFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return  Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return  Center(
              child: Text("Ma'lumot topilmadi"),
            );
          }

          final books = snapshot.data!;

          return ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];

              return Card(
                margin:  EdgeInsets.all(10),
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding:  EdgeInsets.all(10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (book.coverI != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            "https://covers.openlibrary.org/b/id/${book.coverI}-M.jpg",
                            width: 110,
                            height: 160,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 110,
                                height: 160,
                                color: Colors.grey.shade300,
                                child:  Icon(Icons.book, size: 50),
                              );
                            },
                          ),
                        )
                      else
                        Container(
                          width: 110,
                          height: 160,
                          color: Colors.grey.shade300,
                          child:  Icon(Icons.book, size: 50),
                        ),

                       SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              style:  TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                             SizedBox(height: 10),

                            Text(
                              "Author: ${book.authorName?.join(", ") ?? "Unknown"}",
                            ),

                             SizedBox(height: 8),

                            Text(
                              "Published: ${book.firstPublishYear ?? "Unknown"}",
                            ),

                             SizedBox(height: 8),

                            Text(
                              "Edition Count: ${book.editionCount}",
                            ),

                             SizedBox(height: 8),

                            Text(
                              "Ebook: ${book.ebookAccess?.name ?? "Unknown"}",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}