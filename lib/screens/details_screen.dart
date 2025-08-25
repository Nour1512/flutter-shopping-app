import 'package:flutter/material.dart';
import 'package:my_first_app/screens/cart_datails.dart';
import '../models/product.dart';
import 'package:my_first_app/widgets/available_sizes.dart';
import '../providers/cart_provider.dart';

class DetailsScreen extends StatelessWidget {
  final Product product;
  const DetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = CartProvider.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Details")),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red.shade100,
                  ),
                  child: Image.asset(product.image, fit: BoxFit.cover),
                ),
              ],
            ),
            const SizedBox(height: 36),
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              // height: 400,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     SingleChildScrollView(
                  //       scrollDirection: Axis.horizontal,
                  //       child: Text(product.name.toUpperCase(),
                  //       style: const TextStyle(
                  //         fontSize: 26,
                  //         fontWeight: FontWeight.bold,
                  //       ),
                  //       // softWrap: true,
                  //       ),
                  //     ),
                  //     Text('\$' '${product.price}',
                  //     style: const TextStyle(
                  //       fontSize: 22,
                  //       fontWeight: FontWeight.bold
                  //     )
                  //     )
                  //   ],
                  // ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        product.name.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                        // softWrap: true,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '\$'
                      '${product.price}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    product.description,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Available Sizes",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Row(children: const [
                      //   AvailableSizes(size: "US 6"),
                      //   AvailableSizes(size: "US 7"),
                      //   AvailableSizes(size: "US 8"),
                      //   AvailableSizes(size: "US 9"),
                      //   AvailableSizes(size: "US 10"),
                      // ],)
                    ],
                  ),
                  Row(
                    children: const [
                      AvailableSizes(size: "US 6"),
                      AvailableSizes(size: "US 7"),
                      AvailableSizes(size: "US 8"),
                      AvailableSizes(size: "US 9"),
                      AvailableSizes(size: "US 10"),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: const [
                      CircleAvatar(radius: 16, backgroundColor: Colors.red),
                      SizedBox(width: 8),
                      CircleAvatar(radius: 16, backgroundColor: Colors.blue),
                      SizedBox(width: 8),
                      CircleAvatar(radius: 16, backgroundColor: Colors.green),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.center,
          width: double.infinity,
          height: MediaQuery.of(context).size.height / 10,
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 13, 94, 214),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: Row(
            children: [
              Text(
                '\$'
                '${product.price}',
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 90),
              ElevatedButton.icon(
                onPressed: () {
                  provider.toggleProduct(product);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartDetails(),
                    ),
                  );
                },
                icon: const Icon(Icons.send),
                label: const Text("Add to Cart"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
