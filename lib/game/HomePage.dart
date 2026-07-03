import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'game_model.dart';

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage2> {
  late Future<List<Gamemodel>> futureGames;

  final TextEditingController searchController = TextEditingController();

  final PageController pageController = PageController(viewportFraction: .9);

  int currentPage = 0;

  Timer? timer;

  List<Gamemodel> games = [];
  List<Gamemodel> filteredGames = [];

  @override
  void initState() {
    super.initState();

    futureGames = getGames();

    timer = Timer.periodic( Duration(seconds: 4), (timer) {
      if (pageController.hasClients) {
        if (currentPage < 4) {
          currentPage++;
        } else {
          currentPage = 0;
        }

        pageController.animateToPage(
          currentPage,
          duration:  Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    pageController.dispose();
    searchController.dispose();
    super.dispose();
  }

  Future<List<Gamemodel>> getGames() async {
    final response = await http.get(
      Uri.parse("https://www.freetogame.com/api/games"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      games = data.map((e) => Gamemodel.fromJson(e)).toList();

      filteredGames = games;

      return games;
    }

    throw Exception("Internet Error");
  }

  void search(String value) {
    setState(() {
      filteredGames = games.where((e) {
        return e.title.toLowerCase().contains(
          value.toLowerCase(),
        );
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xff111827),
      body: SafeArea(
        child: FutureBuilder<List<Gamemodel>>(
          future: futureGames,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return  Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(
                  snapshot.error.toString(),
                  style:  TextStyle(color: Colors.white),
                ),
              );
            }

            return SingleChildScrollView(
              child: Padding(
                padding:  EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      "GameHub",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                     SizedBox(height: 20),
                    TextField(
                      controller: searchController,
                      onChanged: search,
                      style:  TextStyle(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: "Search games...",
                        hintStyle:  TextStyle(
                          color: Colors.grey,
                        ),
                        prefixIcon:  Icon(
                          Icons.search,
                          color: Colors.grey,
                        ),
                        filled: true,
                        fillColor:  Color(0xff1F2937),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                     SizedBox(height: 25),

                     Text(
                      "Featured Games",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                     SizedBox(height: 18),

                    SizedBox(
                      height: 220,
                      child: PageView.builder(
                        controller: pageController,
                        itemCount: 5,
                        onPageChanged: (i) {
                          setState(() {
                            currentPage = i;
                          });
                        },
                        itemBuilder: (context, index) {
                          final game = filteredGames[index];

                          return Padding(
                            padding:  EdgeInsets.only(right: 12),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.network(
                                    game.thumbnail,
                                    fit: BoxFit.cover,
                                  ),
                                  Container(
                                    decoration:  BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.center,
                                        colors: [
                                          Colors.black87,
                                          Colors.transparent,
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 18,
                                    bottom: 20,
                                    right: 18,
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          game.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style:  TextStyle(
                                            color: Colors.white,
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                         SizedBox(height: 5),
                                        Text(
                                          game.publisher,
                                          style:  TextStyle(
                                            color: Colors.white70,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                     SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                            (index) => AnimatedContainer(
                          duration:  Duration(milliseconds: 300),
                          margin:  EdgeInsets.symmetric(horizontal: 4),
                          width: currentPage == index ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: currentPage == index
                                ? Colors.blue
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),

                     SizedBox(height: 30),
                     SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:  [
                        Text(
                          "Popular Games",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "See All",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                     SizedBox(height: 18),

                    SizedBox(
                      height: 250,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: filteredGames.length > 10
                            ? 10
                            : filteredGames.length,
                        itemBuilder: (context, index) {
                          final game = filteredGames[index];
                          return Container(
                            width: 170,
                            margin:  EdgeInsets.only(right: 15),
                            decoration: BoxDecoration(
                              color:  Color(0xff1F2937),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius:  BorderRadius.vertical(
                                    top: Radius.circular(18),
                                  ),
                                  child: Image.network(
                                    game.thumbnail,
                                    height: 120,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding:  EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        game.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:  TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 17,
                                        ),
                                      ),
                                       SizedBox(height: 8),
                                      Text(
                                        genreValues.reverse[game.genre] ?? "",
                                        style:  TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                       SizedBox(height: 12),
                                      Container(
                                        padding:  EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.blue,
                                          borderRadius:
                                          BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          platformValues
                                              .reverse[game.platform] ??
                                              "",
                                          style:  TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                       SizedBox(height: 15),
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.deepPurple,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(12),
                                            ),
                                          ),
                                          onPressed: () {},
                                          child:  Text(
                                            "View Details",
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                     SizedBox(height: 35),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:  [
                        Text(
                          "New Releases",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "See All",
                          style: TextStyle(
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),

                     SizedBox(height: 18),

                    SizedBox(
                      height: 250,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: filteredGames.length > 10
                            ? 10
                            : filteredGames.length,
                        itemBuilder: (context, index) {
                          final game = filteredGames.reversed.toList()[index];

                          return Container(
                            width: 170,
                            margin:  EdgeInsets.only(right: 15),
                            decoration: BoxDecoration(
                              color:  Color(0xff1F2937),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius:  BorderRadius.vertical(
                                    top: Radius.circular(18),
                                  ),
                                  child: Image.network(
                                    game.thumbnail,
                                    height: 120,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding:  EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        game.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:  TextStyle(
                                          color: Colors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                       SizedBox(height: 8),
                                      Text(
                                        "${game.releaseDate.day}/${game.releaseDate.month}/${game.releaseDate.year}",
                                        style:  TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                       SizedBox(height: 12),
                                      Text(
                                        game.publisher,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:  TextStyle(
                                          color: Colors.white70,
                                        ),
                                      ),
                                       SizedBox(height: 15),
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(12),
                                            ),
                                          ),
                                          child:  Text("Play"),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                     SizedBox(height: 35),
                     Text(
                      "Top Genres",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                     SizedBox(height: 18),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _genreChip("Action", Colors.red),
                        _genreChip("Shooter", Colors.blue),
                        _genreChip("RPG", Colors.green),
                        _genreChip("MMORPG", Colors.orange),
                        _genreChip("Strategy", Colors.purple),
                        _genreChip("Sports", Colors.teal),
                        _genreChip("Racing", Colors.pink),
                        _genreChip("Fantasy", Colors.indigo),
                      ],
                    ),

                     SizedBox(height: 35),
                    Container(
                      padding:  EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color:  Color(0xff1F2937),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                           Icon(
                            Icons.sports_esports,
                            color: Colors.blue,
                            size: 55,
                          ),
                           SizedBox(height: 15),
                           Text(
                            "Discover Amazing Games",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                           SizedBox(height: 10),
                           Text(
                            "Browse hundreds of free games from the FreeToGame API.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                            ),
                          ),
                           SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                padding:  EdgeInsets.symmetric(
                                  vertical: 15,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              icon:  Icon(Icons.explore),
                              label:  Text(
                                "Explore Games",
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                     SizedBox(height: 30),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _genreChip(String title, Color color) {
    return Container(
      padding:   EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: color,
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}