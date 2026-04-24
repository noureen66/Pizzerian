import 'package:flutter/material.dart';
import 'package:my_app/components/build_card.dart';
import 'package:my_app/components/build_footer.dart';
import 'favorits.dart';
import 'package:my_app/pages/orders.dart';

// HomePage
// └── Scaffold
//     ├── AppBar
//     ├── body: Padding -> Column
//     │   ├── Row (Delivery & Dine In) -> 2 Columns
//     │   ├── Container (Main Image)
//     │   ├── Row (Explore Menu Text)
//     │   ├── Row (Menu Cards Row 1)
//     │   └── Row (Menu Cards Row 2)
//     └── bottomNavigationBar: Container -> Row
//         ├── buildFooterButton(Home)
//         ├── buildFooterButton(Favorits)
//         ├── buildFooterButton(Orders)
//         └── buildFooterButton(Profile)

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pizza Home", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Delivery & Dine in icons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Delivery
                Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.delivery_dining,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Delivery"),
                  ],
                ),

                // Dine in
                Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.restaurant, color: Colors.red),
                    ),
                    SizedBox(height: 5),
                    Text("Dine In"),
                  ],
                ),
              ],
            ),
            Container(
              width: 400,
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Image.asset("assets/images/pic1.jpg"),
            ),

            //for space
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [Text("Explore Menu 🍕")],
            ),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildCard(
                  "assets/images/execlusiveHome.jpg",
                  "Execlusive Deals",
                ),
                buildCard("assets/images/limopizzaHome.jpg", "Limo"),
                buildCard("assets/images/formeHome.jpg", "For Me"),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildCard("assets/images/pizzaHome.jpg", "Pizza"),
                buildCard("assets/images/startersHome.jpg", "Starters"),
                buildCard("assets/images/pastaHome.jpg", "Pasta"),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildFooterButton(Icons.home, "Home", () {}, Colors.red),
            buildFooterButton(Icons.favorite, "Favorits", () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => FavoritsPage()),
              );
            }, Colors.grey),
            buildFooterButton(Icons.shopping_bag, "Orders", () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => OrdersPage()),
              );
            }, Colors.grey),
          ],
        ),
      ),
    );
  }
}
