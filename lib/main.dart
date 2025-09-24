import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GameEnginesPage(),
    );
  }
}

class GameEnginesPage extends StatefulWidget {
  @override
  _GameEnginesPageState createState() => _GameEnginesPageState();
}

class _GameEnginesPageState extends State<GameEnginesPage> {
  final List<String> _images = [
    'assets/images/unity.png',
    'assets/images/unreal.png',
    'assets/images/godot.png',
    'assets/images/gamemaker.png',
    'assets/images/cryengine.png',
  ];
  int _currentIndex = 0;

  void _changeImage() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _images.length;
    });
  }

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

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 250,
                    child: GestureDetector(
                      onTap: _changeImage,
                      child: Image.asset(
                        _images[_currentIndex],
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Популярные игровые движки:\n'
                        '1. Unity — универсальный движок для 2D/3D игр, популярен среди инди-разработчиков.\n'
                        '2. Unreal Engine — мощный для высококачественной графики, используется в AAA-играх.\n'
                        '3. Godot — открытый исходный код, бесплатный, подходит для 2D и 3D.\n'
                        '4. GameMaker — простой для 2D-игр, не требует глубокого программирования.\n'
                        '5. CryEngine — фокус на реалистичной графике и открытых мирах.',
                    style: TextStyle(fontSize: 16),
                    textAlign: TextAlign.left,
                  ),
                ),
              ],
            ),

            Expanded(
              child: SizedBox(),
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