import 'package:flutter/material.dart';

class HomePageMenu extends StatelessWidget {
  HomePageMenu({super.key});

  final List<Map<String, dynamic>> _menuList = [
    {
      "id": 1,
      "day": "Lun - Mie - Vie",
      "price": 5,
      "imageUrl":
          "https://i.pinimg.com/736x/7c/fb/ef/7cfbefbe12a210f60aae9005fca03c82.jpg",
    },
    {
      "id": 2,
      "day": "Lun - Mar",
      "price": 7,
      "imageUrl":
          "https://www.tupperware.com.ar/service/appng/tupperware-products/webservice/recipeImages/083938_666x468.jpg",
    },
    {
      "id": 3,
      "day": "Mar - Jue - Sab",
      "price": 6.5,
      "imageUrl": "https://f.rpp-noticias.io/2025/08/27/213621_1785472.jpg",
    },
    {
      "id": 4,
      "day": "Martes - Miercoles",
      "price": 10,
      "imageUrl":
          "https://www.laylita.com/recetas/wp-content/uploads/2022/12/Arroz-chaufa-con-pollo.jpg",
    },
    {
      "id": 5,
      "day": "Martes - Miercoles",
      "price": 10,
      "imageUrl":
          "https://media-cdn.tripadvisor.com/media/photo-s/1d/f1/53/49/deliciosas-alitas-bbq.jpg",
    },
  ];
  Widget _buildMenuCard(double screenWidth, Map<String, dynamic> menuMap) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(width: 2, color: Colors.black),
      ),

      child: Row(
        children: [
          //PRIMERA FORMA DE BORDES CON IMAGENES
          /* ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      "https://i.pinimg.com/736x/7c/fb/ef/7cfbefbe12a210f60aae9005fca03c82.jpg",
                      height: screenWidth / 4,
                      width: screenWidth / 4,
                      fit: BoxFit.cover,

                    ),
                  ), */

          //SEGUNDA FORMA DE BORDES CON IMAGENES(AQUI PUEDES AÑADIR COSAS A LA IMAGEN)
          Container(
            width: screenWidth / 4,
            height: screenWidth / 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(menuMap["imageUrl"]),
              ),
            ),
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Menu : ${menuMap["id"]}", style: TextStyle(fontSize: 20)),
              Text(
                menuMap["day"],
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
              ),
              Text(
                "s/${menuMap["price"]}",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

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
            Column(
              children: List.generate(
                _menuList.length,
                (i) => _buildMenuCard(screenWidth, _menuList[i])
              ),
            ),
          ],
        ),
      ),
    );
  }
}
