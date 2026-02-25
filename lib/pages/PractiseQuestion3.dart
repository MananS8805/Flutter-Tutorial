import 'package:flutter/material.dart';
import 'package:semester6mad/main.dart';
import 'package:semester6mad/pages/addProduct.dart';

class Practisequestion3 extends StatefulWidget {
  _Practisequestion3State createState() => _Practisequestion3State();
}

class product {
  final String item;
  final double price;

  product({required this.item, required this.price});
}

List<product> Cart = [];

class AppDrawer extends StatelessWidget {
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Text("Menu")),
          ListTile(
            leading: Icon(Icons.shop),
            title: Text("Add Products"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => Addproduct()),
            ),
          ),
        ],
      ),
    );
  }
}

class _Practisequestion3State extends State<Practisequestion3> {
  int get itemCount => Cart.length;
  double get totalValue => Cart.fold(0.0, (sum, p) => sum + p.price);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(
        title: Text("Shopping page"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => Addproduct()),
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Cart.isEmpty
          ? Center(child: Text("Go do some shopping"))
          : Column(
              children: [
                Expanded(
                  child: Center(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      width: MediaQuery.of(context).size.width * 0.5,
                      child: ListView.builder(
                        itemCount: Cart.length,
                        itemBuilder: (context, index) {
                          final purchase = Cart[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 16,
                            ),
                            child: ListTile(
                              title: Text(purchase.item),
                              trailing: Text("\$${purchase.price.toString()}"),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

                Container(
                  color: Colors.blue,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text("items : $itemCount"),
                      Text("Total Value : ${totalValue.toString()}"),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
