import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:untitled10/news_app/service/networking_service.dart';
import '../service/networking_service.dart';

class PostPage extends StatefulWidget {
  final String title;
  final String api;

  const PostPage({
    super.key,
    required this.title,
    required this.api,
  });

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  List items = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    String? response = await Network.GET(widget.api, {});
    if (response != null) {
      setState(() {
        items = jsonDecode(response);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(widget.title),
      ),
      body: items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          var currentItem = items[index];
          String displayTitle = currentItem["title"]?.toString() ??
              currentItem["name"]?.toString() ??
              currentItem["body"]?.toString() ??
              "No Content";

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFF34336),
              child: Text(
                "${index + 1}",
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(
              displayTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          );
        },
      ),
    );
  }
}