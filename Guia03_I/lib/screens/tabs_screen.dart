import 'package:flutter/material.dart';   

class TabsScreen extends StatelessWidget {   
  const TabsScreen({super.key});             

  @override
  Widget build(BuildContext context) {       
    return DefaultTabController(             
      length: 10,                            
      child: Scaffold(                       
        body: SafeArea(                      
          child: Column(
            children: [

              Container(
                color: const Color.fromARGB(255, 75, 68, 144),        
                child: TabBar(
                  isScrollable: true,
                  indicatorColor: Colors.white,      
                  labelColor: const Color.fromARGB(255, 255, 255, 255),          
                  unselectedLabelColor: const Color.fromARGB(255, 113, 117, 114), 
                  // === Estilo del texto ===
                  labelStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Times New Roman',
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                    fontStyle: FontStyle.italic,
                  ),
                  tabs: const [   // Definición de pestañas
                    Tab(text: 'Tab 1'), Tab(text: 'Tab 2'), Tab(text: 'Tab 3'), Tab(text: 'Tab 4'), Tab(text: 'Tab 5'), 
                    Tab(text: 'Tab 6'), Tab(text: 'Tab 7'), Tab(text: 'Tab 8'), Tab(text: 'Tab 9'), Tab(text: 'Tab 10'),
                  ],
                ),
              ), // Fin Container + TabBar

              Expanded(
                child: Container(
                  color: const Color.fromARGB(255, 17, 25, 103), // Fondo del área de contenido
                  child: TabBarView(
                    children: const [
                      Center(child: Icon(Icons.directions_car_outlined, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.directions_transit_filled_outlined, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.directions_bike_sharp, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.directions_walk_sharp, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.airplanemode_active, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.train, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.directions_boat, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.motorcycle, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.directions_subway, size: 100, color: Colors.white)),
                      Center(child: Icon(Icons.directions_bus, size: 100, color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}