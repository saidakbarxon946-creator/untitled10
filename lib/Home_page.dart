import 'package:flutter/material.dart';
import 'package:untitled10/model/Post_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Networking Apilar',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        children: [
          _buildApiButton(
            context,
            title: 'Posts',
            page: const PostPage(title: 'Posts', api: '/posts'),
          ),
          _buildApiButton(
            context,
            title: 'Todos',
            page: const PostPage(title: 'Todos', api: '/todos'),
          ),
          _buildApiButton(
            context,
            title: 'Comments',
            page: const PostPage(title: 'Comments', api: '/comments'),
          ),
          _buildApiButton(
            context,
            title: 'Alboms',
            page: const PostPage(title: 'Alboms', api: '/albums'),
          ),
          _buildApiButton(
            context,
            title: 'Photos',
            page: const PostPage(title: 'Photos', api: '/photos'),
          ),
        ],
      ),
    );
  }

  Widget _buildApiButton(
    BuildContext context, {
    required String title,
    required Widget page,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        child: Container(
          width: double.infinity,
          height: 110,
          decoration: BoxDecoration(
            color: const Color(0xFFF34336),
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
