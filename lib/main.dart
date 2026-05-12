import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}
 
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
 
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
 
class _MyHomePageState extends State<MyHomePage> {
  final double _minSize = 50;
  final double _maxSize = 400;

  double _red = 0;
  double _grenn = 0;
  double _blue = 0;
  double _size = 200;

  void _changeIconSize(double size){
    setState(() {
      _size = size.clamp(_minSize, _maxSize).toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Flutter State'),
          actions: [
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: () {
                setState(() {
                  _size = (_size - 10).clamp(_minSize, _maxSize).toDouble();
                });
              },
            ),
            IconButton(
              icon: const Text('S'),
              onPressed: () {
                _changeIconSize(100);
              },
            ),
            IconButton(
              icon: const Text('M'),
              onPressed: () {
                _changeIconSize(200);
              },
            ),
            IconButton(
              icon: const Text('L'),
              onPressed: () {
                _changeIconSize(300);
              },
            ),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                setState(() {
                  _size = (_size + 10).clamp(_minSize, _maxSize).toDouble();
                });
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: Center(
                child: Icon(
                  Icons.lock_clock,
                  size: _size,
                  color: Color.fromARGB(255, _red.toInt(), _grenn.toInt(), _blue.toInt()),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Slider(
                      activeColor: Colors.red,
                      value: _red,
                      min: 0,
                      max: 255,
                      onChanged: (value) {
                        setState(() {
                          _red = value;
                        });
                      },
                    ),
                  ),
                  Text(
                    '${_red.toInt()}',
                    style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Slider(
                      activeColor: Colors.green,
                      value: _grenn,
                      min: 0,
                      max: 255,
                      onChanged: (value) {
                        setState(() {
                          _grenn = value;
                        });
                      },
                    ),
                  ),
                  Text(
                    '${_grenn.toInt()}',
                    style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Slider(
                      activeColor: Colors.blue,
                      value: _blue,
                      min: 0,
                      max: 255,
                      onChanged: (value) {
                        setState(() {
                          _blue = value;
                        });
                      },
                    ),
                  ),
                  Text(
                    '${_blue.toInt()}',
                    style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
 