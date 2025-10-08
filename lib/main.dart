import 'package:flutter/material.dart';

/*
void main() {
  runApp(MyApp());
}*/

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GameEnginesPage(),
    );
  }
}

class GameEnginesPage extends StatelessWidget {
  final List<String> _images = [
    'assets/images/unity.png',
    'assets/images/unreal.png',
    'assets/images/godot.png',
    'assets/images/gamemaker.png',
    'assets/images/cryengine.png',
  ];

  final List<Map<String, String>> _engines = [
    {'name': 'Unity', 'desc': 'универсальный движок для 2D/3D игр, популярен среди инди-разработчиков.'},
    {'name': 'Unreal Engine', 'desc': 'мощный для высококачественной графики, используется в AAA-играх.'},
    {'name': 'Godot', 'desc': 'открытый исходный код, бесплатный, подходит для 2D и 3D.'},
    {'name': 'GameMaker', 'desc': 'простой для 2D-игр, не требует глубокого программирования.'},
    {'name': 'CryEngine', 'desc': 'фокус на реалистичной графике и открытых мирах.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Игровые движки'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Игровые движки',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                fontFamily: 'Wizard',
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),

            Text(
              'Игровые движки — это программное обеспечение, которое упрощает создание видеоигр, предоставляя инструменты для графики, физики, анимации и логики. Они позволяют разработчикам фокусироваться на геймплее, а не на базовых механиках. Популярные движки используются для 2D и 3D игр на различных платформах.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.left,
            ),
            SizedBox(height: 20),

            // Горизонтальный ListView
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _images.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: SizedBox(
                        width: 100,
                        height: 100,
                        child: Image.asset(
                          _images[index],
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),

            // Вертикальный ListView
            Expanded(
              child: ListView.builder(
                itemCount: _engines.length,
                itemBuilder: (context, index) {
                  final engine = _engines[index];
                  return GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(engine['name']!)),
                      );
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Icon(Icons.gamepad, color: Colors.blue),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '${engine['name']} — ${engine['desc']}',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.check_circle, color: Colors.green),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.person, size: 24, color: Colors.blue),
                    SizedBox(width: 8),
                    Text(
                      'Воронцов Сергей Сергеевич\nИКБО-26-22',
                      style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}