import 'package:flutter/material.dart';

// Definimos un widget sin estado llamado Pagina02
class Pagina02 extends StatelessWidget {
  const Pagina02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Estructura principal de la pantalla
      appBar: AppBar(
        title: Text("Página 02"), // Título en la barra superior
      ), // AppBar
      body: Padding(
        padding: const EdgeInsets.all(20), // Márgenes de 20 píxeles
        child: Column(
          children: [
            // Título principal de la página
            Text(
              "FIREBASE",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            // Texto descriptivo
            Text(
              'Firebase es una plataforma de Google que ayuda a crear '
              'aplicaciones móviles y web más rápido. Permite guardar datos '
              'en la nube en tiempo real, manejar usuarios con inicio de sesión, '
              'enviar notificaciones y hasta alojar la app sin servidores complicados.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.justify, // Texto justificado
            ),
            SizedBox(
              height: 15, // Espacio entre el texto y el botón
            ),
            // Botón para regresar a la página anterior
            ElevatedButton(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center, // Centra el contenido
                children: [
                  Text(
                    "Regresar a la pagina anterior",
                    style: TextStyle(fontSize: 20),
                  ),
                  Icon(Icons.arrow_forward_ios), // Icono de flecha
                ],
              ), // Row
              onPressed: () => {
                Navigator.pop(context), 
              },
            ), 
          ],
        ), 
      ), 
    ); 
  }
}
