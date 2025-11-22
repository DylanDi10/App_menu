import 'package:flutter/material.dart';

class HomePageMenu extends StatelessWidget {
  const HomePageMenu({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text("SetState Cards Assets App"),
        foregroundColor: Colors.white,
        centerTitle: true,
        backgroundColor: Color(0xFFEEA339),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Seleccione su mejor opción: ",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 32),
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.red,
              child: Row(
                children: [
                  Image.network(
                    "https://i.pinimg.com/736x/7c/fb/ef/7cfbefbe12a210f60aae9005fca03c82.jpg",
                    height: screenWidth / 4,
                    width: screenWidth / 4,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Menu 1: ",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                      Text(
                        "Lun - Mie - Vie",
                        style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w300),
                      ),
                      Text(
                        "s/12.00",
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ), 
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
