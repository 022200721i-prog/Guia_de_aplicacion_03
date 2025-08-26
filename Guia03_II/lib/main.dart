import 'package:Guia03_II/pages/pagina02.dart';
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
      theme: ThemeData( 
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 199, 60, 60)), 
        useMaterial3: true, 
      ), 
      home: const MyHomePage(title: 'Página 01: Navegando :D'), 
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title}); 

  final String title; 

  @override
  State<MyHomePage> createState() => _MyHomePageState(); 
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar( 
        title: Text(widget.title), 
      ), // AppBar
      body: Center( 
        child: Column( 
          mainAxisAlignment: MainAxisAlignment.center, 
          children: <Widget>[ 
            Text('Home'), 
            ElevatedButton( 
              child: Text("Ir a la página 02"), 
              onPressed: () => { 
                Navigator.push( 
                  context, 
                  MaterialPageRoute(builder: (context) => Pagina02()), 
                ),
              },
            ),
          ],
        ),
      ),
    );
  }
}
