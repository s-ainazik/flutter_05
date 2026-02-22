import 'package:flutter/material.dart';

class ConfirmationPage extends StatelessWidget {
  final String productTitle;
  const ConfirmationPage({super.key, required this.productTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Подтверждение заказа'), centerTitle: true, automaticallyImplyLeading: false),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 100),

              SizedBox(height: 14),

              Text(
                "Заказ успешно оформлен",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 16),

              Text(
                productTitle,
                style: TextStyle(fontSize: 18, color: Colors.grey),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 40),

              ElevatedButton(onPressed: (){
                Navigator.popUntil(context, (route)=>route.isFirst);
              },
              child: Text('Вернуться в каталог'),)
            ],
          ),
        ),
      ),
    );
  }
}
