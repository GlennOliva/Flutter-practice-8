import 'package:flutter/material.dart';

class Pavlova extends StatelessWidget {
  const Pavlova({super.key});

  final String description =
      'Pavlova is a meringue-based dessert known for its crisp,'
      'airy crust and soft, marshmallow-like interior. Its typically topped with'
      ' whipped cream and fresh fruit, and is a popular dessert in Australia and'
      'New Zealand, named after the Russian ballerina Anna Pavlova.';

  buildcolumn() => Column(
    children: [
      Image.asset('assets/pavlova.jpg'),
      const SizedBox(height: 10),
      const Text(
        'Strawberry Pavlova',
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Container(
        margin: const EdgeInsets.all(15),
        child: Text(
          description,
          textAlign: TextAlign.justify,
          style: TextStyle(fontSize: 19),
        ),
      ),
    ],
  );

  buildStar(int rating, int numreviews) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      for (int i = 1; i <= rating; i++)
        const Icon(Icons.star, color: Colors.green, size: 30),
      for (int i = 1; i <= (5 - rating); i++) const Icon(Icons.star, size: 30),
      const SizedBox(width: 20),
      Text(
        '$numreviews Reviews',
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
    ],
  );

  buildIconTab(iconval, title, time) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(iconval, color: Colors.green),
      const SizedBox(height: 10),
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Text(time, style: const TextStyle(fontWeight: FontWeight.bold)),
    ],
  );

  buildRowTabs() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      buildIconTab(Icons.kitchen, 'PREP', '25 minutes'),
      const SizedBox(width: 15),
      buildIconTab(Icons.timer, 'COOK', '40 minutes'),
      const SizedBox(width: 15),
      buildIconTab(Icons.food_bank, 'FOOD', '20 minutes'),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Strawberry Pavlova',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Center(
        child: ListView(
          children: [
            buildcolumn(),
            buildStar(2, 50),
            const SizedBox(height: 30),
            buildRowTabs(),
          ],
        ),
      ),
    );
  }
}
