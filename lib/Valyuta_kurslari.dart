import 'package:flutter/material.dart';



class Currency {
  final String name;
  final String code;
  final double rate;
  final double change;

  Currency({
    required this.name,
    required this.code,
    required this.rate,
    required this.change,
  });
}

class ValyutaKurslari extends StatelessWidget {
  ValyutaKurslari({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CurrencyScreen(),
    );
  }
}

class CurrencyScreen extends StatelessWidget {
  CurrencyScreen({super.key});

  final List<Currency> currencies = [
    Currency(
      name: "AQSH dollari",
      code: "USD",
      rate: 12955.26,
      change: -6.75,
    ),
    Currency(
      name: "EVRO",
      code: "EUR",
      rate: 13327.08,
      change: -38.05,
    ),
    Currency(
      name: "Rossiya rubli",
      code: "RUB",
      rate: 126.44,
      change: 0.42,
    ),
    Currency(
      name: "Angliya funt sterlingi",
      code: "GBP",
      rate: 15802.83,
      change: -35.45,
    ),
    Currency(
      name: "Yaponiya iyenasi",
      code: "JPY",
      rate: 83.21,
      change: 0.58,
    ),
    Currency(
      name: "Ozarbayjon manati",
      code: "AZN",
      rate: 7620.74,
      change: -3.97,
    ),
    Currency(
      name: "Bangladesh takasi",
      code: "BDT",
      rate: 106.63,
      change: 0.17,
    ),
    Currency(
      name: "Bolgariya levi",
      code: "BGN",
      rate: 6813.54,
      change: -19.72,
    ),
    Currency(
      name: "Bahrayn dinori",
      code: "BHD",
      rate: 34373.20,
      change: -17.91,
    ),
    Currency(
      name: "Bruney dollari",
      code: "BND",
      rate: 9474.37,
      change: -11.18,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title:  Text(
          "Valyutalar Kursi",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme:  IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        padding:  EdgeInsets.all(8),
        itemCount: currencies.length,
        itemBuilder: (context, index) {
          final currency = currencies[index];

          return Card(
            elevation: 2,
            margin:  EdgeInsets.only(bottom: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding:  EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currency.name,
                        style:  TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                       SizedBox(height: 4),
                      Text(
                        currency.code,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),


                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                              "${currency.rate.toStringAsFixed(2)} ",
                              style:  TextStyle(
                                color: Colors.lightBlue,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                             TextSpan(
                              text: "so'm",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                       SizedBox(height: 4),
                      Text(
                        currency.change.toStringAsFixed(2),
                        style: TextStyle(
                          color: currency.change >= 0
                              ? Colors.green
                              : Colors.red,
                          fontSize: 14,
                        ),
                      ),
                    ],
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