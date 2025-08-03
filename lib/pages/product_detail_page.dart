import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app_flutter/providers/cart_provider.dart';

class ProductDetailPage extends StatefulWidget {
  final Map<String, Object> product;
  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int selectedSize = 0;

  void onTap() {
    if (selectedSize != 0) {
      Provider.of<CartProvider>(context, listen: false).addProduct({
        'id': widget.product['id'],
        'title': widget.product['title'],
        'price': widget.product['price'],
        'size': selectedSize,
        'company': widget.product['company'],
        'imageUrl': widget.product['imageUrl'],
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product added successfully!')),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a size!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new), // Shows "<"-like icon
          onPressed: () {
            Navigator.pop(context); // Goes back to previous screen
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            Text(
              widget.product['title'] as String,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Image.asset(
                widget.product['imageUrl'] as String,
                height: 200, // constrain height to avoid overflow
                //fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(245, 247, 249, 1),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Column(
                children: [
                  Text(
                    '\$${widget.product['price']}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: (widget.product['sizes'] as List<int>).length,
                      itemBuilder: (context, index) {
                        final size =
                            (widget.product['sizes'] as List<int>)[index];

                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedSize = size;
                              });
                            },
                            child: Chip(
                              label: Text(size.toString()),
                              backgroundColor:
                                  selectedSize == size
                                      ? Theme.of(context).colorScheme.primary
                                      : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      fixedSize: const Size(350, 50)//minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text(
                      'Add To Cart',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // body: Column(
      //   children: [
      //     Text(
      //       widget.product['title'] as String,
      //       style: Theme.of(context).textTheme.titleLarge,
      //     ),
      //     const Spacer(),
      //     Padding(
      //       padding: EdgeInsets.all(16),
      //       child: Image.asset(widget.product['imageUrl'] as String),
      //     ),
      //     const Spacer(flex: 2),
      //     Container(
      //       height: 250,
      //       decoration: BoxDecoration(
      //         color: Color.fromRGBO(245, 247, 249, 1),
      //         borderRadius: BorderRadius.circular(40),
      //       ),
      //       child: Column(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Text(
      //             '\$${widget.product['price']}',
      //             style: Theme.of(context).textTheme.titleLarge,
      //           ),
      //           const SizedBox(height: 10),
      //           SizedBox(
      //             height: 50,
      //             child: ListView.builder(
      //               scrollDirection: Axis.horizontal,
      //               itemCount: (widget.product['sizes'] as List<int>).length,
      //               itemBuilder: (context, index) {
      //                 final size =
      //                     (widget.product['sizes'] as List<int>)[index];

      //                 return Padding(
      //                   padding: const EdgeInsets.all(8.0),
      //                   child: GestureDetector(
      //                     onTap: () {
      //                       setState(() {
      //                         selectedSize = size;
      //                       });
      //                     },
      //                     child: Chip(
      //                       label: Text(size.toString()),
      //                       backgroundColor:
      //                           selectedSize == size
      //                               ? Theme.of(context).colorScheme.primary
      //                               : null,
      //                     ),
      //                   ),
      //                 );
      //               },
      //             ),
      //           ),

      //           Padding(
      //             padding: const EdgeInsets.all(20.0),
      //             child: ElevatedButton(
      //               onPressed: onTap,
      //               style: ElevatedButton.styleFrom(
      //                 backgroundColor: Theme.of(context).colorScheme.primary,
      //                 minimumSize: const Size(double.infinity, 50),
      //               ),
      //               child: const Text(
      //                 'Add To Cart',
      //                 style: TextStyle(color: Colors.black),
      //               ),
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //   ],
      // ),
    );
  }
}
