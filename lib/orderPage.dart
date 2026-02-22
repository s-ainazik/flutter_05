import 'package:flutter/material.dart';
import 'package:flutter_application_5/confirmationPage.dart';

class OrderPage extends StatelessWidget {
  final String productTitle;

 const OrderPage({super.key, required this.productTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Заказ и оплата'), centerTitle: true),
      body: Padding(padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ваш заказ', style: TextStyle(
            fontSize: 18, fontWeight:  FontWeight.bold),
          ),
          
        SizedBox(height: 8,),
        
        Text(productTitle),
        
        SizedBox(height: 24,),
        
        Text('Способ оплаты',  style: TextStyle(
            fontSize: 18, fontWeight:  FontWeight.bold),
            ),
            SizedBox(height: 12,),

            ListTile(
              leading: Icon(Icons.credit_card),
              title: Text('Банковская карта'),

            ),
ListTile(
              leading: Icon(Icons.account_balance_wallet),
              title: Text('Кошелек'),

            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: Text('Оплатить'),onPressed: (){
                Navigator.pushReplacement(context,
                MaterialPageRoute(
                  builder: (_)=> ConfirmationPage(productTitle: productTitle),),);
              }, 
            ),
            )
        ],
      ),
      ),
    );
  }
}
