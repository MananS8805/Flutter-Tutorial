import 'package:flutter/material.dart';
import 'package:semester6mad/pages/practiseQuestion5.dart';

class ViewCar extends StatefulWidget {
  // Changed to StatefulWidget to manage the controller
  @override
  State<ViewCar> createState() => _ViewCarState();
}

class _ViewCarState extends State<ViewCar> {
  final PageController _pageController = PageController(viewportFraction: 0.8);

  void _nextPage() {
    _pageController.nextPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _prevPage() {
    _pageController.previousPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Appdrawer(),
      appBar: AppBar(title: Text('Showroom')),
      body: showroom.isEmpty
          ? Center(child: Text("No cars in showroom"))
          : Stack(
              alignment: Alignment.center,
              children: [
                // 1. The Horizontal Sliding List
                PageView.builder(
                  controller: _pageController,
                  itemCount: showroom.length,
                  itemBuilder: (context, index) {
                    final car = showroom[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Circular Image Container
                        Container(
                          width: 400,
                          height: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Colors.grey[200],
                            image: DecorationImage(
                              image: AssetImage(car.imagePath),
                              fit: BoxFit.cover,
                            ),
                            border: Border.all(color: Colors.blue, width: 3),
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          car.model_name,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          car.company_name,
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        Text(
                          '\$${car.price}',
                          style: TextStyle(fontSize: 20, color: Colors.green),
                        ),
                      ],
                    );
                  },
                ),

                // 2. Left Arrow
                Positioned(
                  left: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: _prevPage,
                    ),
                  ),
                ),

                // 3. Right Arrow
                Positioned(
                  right: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: IconButton(
                      icon: Icon(Icons.arrow_forward, color: Colors.white),
                      onPressed: _nextPage,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
