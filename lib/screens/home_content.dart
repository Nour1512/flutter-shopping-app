import 'package:flutter/material.dart';
import 'package:my_first_app/screens/details_screen.dart';
import '../models/my_products.dart';
import 'package:my_first_app/models/product.dart';
import 'package:my_first_app/widgets/product_card.dart';
import 'dart:math';

class Homecontent extends StatefulWidget {
  const Homecontent({super.key});

  @override
  State<Homecontent> createState() => _HomecontentState();
}

class _HomecontentState extends State<Homecontent> {
  int isSelected = 0;
  late List<Product> offerProducts;

  void initState() {
    super.initState();

    final random = Random();
    final all = List<Product>.from(MyProducts.allProducts);
    all.shuffle(random);
    offerProducts = all.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Our Products",
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildproductcategory(index: 0, name: "All Products"),
                  _buildproductcategory(index: 1, name: "Sneakers"),
                  _buildproductcategory(index: 2, name: "Cleats"),
                  _buildproductcategory(index: 3, name: "Basketball Shoes"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Products Grid
            _buildProductsSection(),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "🔥 Hot Offers",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 250,
              child: ListView.builder(
                itemCount: offerProducts.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final product = offerProducts[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Productcard(product: product),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsSection() {
    final products = isSelected == 0
        ? MyProducts.allProducts
        : isSelected == 1
        ? MyProducts.normalShoes
        : isSelected == 2
        ? MyProducts.footballShoes
        : MyProducts.basketballShoes;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: (100 / 140),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailsScreen(product: product),
            ),
          ),
          child: Productcard(product: product),
        );
      },
    );
  }

  _buildproductcategory({required int index, required String name}) =>
      GestureDetector(
        onTap: () => setState(() => isSelected = index),
        child: Container(
          width: 150,
          height: 40,
          margin: const EdgeInsets.only(top: 10, right: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected == index ? Colors.red : Colors.red.shade300,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(name, style: const TextStyle(color: Colors.white)),
        ),
      );
}
