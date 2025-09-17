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

class GameEnginesPage extends StatelessWidget {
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
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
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
                  child: Image.network(
                    'https://avatars.mds.yandex.net/i?id=e713adcea0502359471334436ec1f5bb_l-4011426-images-thumbs&n=13',
                    fit: BoxFit.contain,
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
              child: SizedBox(), // Заполняет оставшееся пространство
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Text(
                  'Воронцов Сергей Сергеевич\nИКБО-26-22',
                  style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}