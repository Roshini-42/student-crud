import 'package:flutter/material.dart';
class ProductPage extends StatefulWidget {
  Map<String,dynamic> product={};
   ProductPage({super.key,required this.product});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text("Product:${widget.product["id"].toString()}"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 300,
            width: 400,
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage(widget.product["images"][0]),fit: BoxFit.fill)
            ),
          ),
          Text(widget.product["title"],style: TextStyle(fontWeight: FontWeight.bold,
          fontSize: 20),),
          Text("category:${widget.product["category"]}",style: TextStyle(fontSize: 19),),
          Text("price :₹${widget.product["price"].toString()}",style: TextStyle(fontSize: 19),),
          Text("description:${widget.product["description"]}"),

        ],
      ),
    );
  }
}
