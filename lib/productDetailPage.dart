import 'package:flutter/material.dart';
import 'package:flutter_application_5/orderPage.dart';

class ProductDetailPage extends StatelessWidget {
  final String title;
  final String desc;
  final String imageUrl;

  const ProductDetailPage({
    super.key,
    required this.title,
    required this.desc,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(imageUrl, height: 200, fit: BoxFit.cover),

            SizedBox(height: 12),

            Text(desc),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: Text('Купить'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderPage(productTitle:title)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
