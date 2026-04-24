// //Resources
// //Search Delegate
// //https://www.youtube.com/watch?v=CsfF0QApW30
// //https://www.youtube.com/watch?v=sTRSAt5B0m8
//Shared Prefrences
//https://www.youtube.com/watch?v=sa_U0jffQII

/*For Task 3: 3-Search Delegate*/
/*For Task 4: 1-Shared Prefrences */
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_app/components/build_footer.dart';
import 'package:my_app/pages/home.dart';
import 'package:my_app/pages/orders.dart';

class FavoritsPage extends StatefulWidget {
  const FavoritsPage({super.key});

  @override
  State<FavoritsPage> createState() => _FavoritsPageState();
}

class _FavoritsPageState extends State<FavoritsPage> {
  List<String> favorits = [];

  @override
  void initState() {
    super.initState();
    loadFavorits();
  }

  Future<void> loadFavorits() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        favorits =
            prefs.getStringList('favorits') ??
            [
              "Pepperoni pizza",
              "Limo Pizza",
              "Super Limo pizza",
              "Wings bucket spicy",
              "Garlic bread",
              "Duetto Salad",
            ];
      });
    } catch (e) {
      setState(() {
        favorits = [
          "Pepperoni pizza",
          "Limo Pizza",
          "Super Limo pizza",
          "Wings bucket spicy",
          "Garlic bread",
          "Duetto Salad",
        ];
      });
    }
  }

  Future<void> saveFavorits() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorits', favorits);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favourits", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            onPressed: () async {
              await showSearch(
                context: context,
                delegate: CustomSearch(favorits, saveFavorits),
              );
              setState(() {});
            },
            icon: Icon(Icons.search_sharp),
          ),
        ],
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
            buildFooterButton(Icons.home, "Home", () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            }, Colors.grey),
            buildFooterButton(Icons.favorite, "Favorits", () {}, Colors.red),
            buildFooterButton(Icons.shopping_bag, "Orders", () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => OrdersPage()),
              );
            }, Colors.grey),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: favorits.length,
        itemBuilder: (context, i) {
          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              title: Text(favorits[i]),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() {
                    favorits.removeAt(i);
                    saveFavorits();
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------
// Search Delegate
class CustomSearch extends SearchDelegate {
  final List<String> favorits;
  final Future<void> Function() saveFavorits;
  List<String> filterList = [];

  CustomSearch(this.favorits, this.saveFavorits);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: Icon(Icons.close),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results =
        favorits
            .where(
              (element) => element.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();

    if (results.isEmpty) {
      return Center(child: Text("No item found"));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(results[index]),
          trailing: IconButton(
            icon: Icon(Icons.favorite, color: Colors.red),
            onPressed: () {},
          ),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    filterList =
        query.isEmpty
            ? favorits
            : favorits
                .where(
                  (element) =>
                      element.toLowerCase().contains(query.toLowerCase()),
                )
                .toList();

    return ListView.builder(
      itemCount: filterList.length,
      itemBuilder: (context, i) {
        return ListTile(
          title: Text(filterList[i]),
          onTap: () {
            query = filterList[i];
            showResults(context);
          },
        );
      },
    );
  }
}
