import 'dart:convert';
import 'package:api/ecommerce/Product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map<String,dynamic> bodyData={};
  List products=[];
  Future<productClass> getDetails() async{
    try{
      var apiResponse=  await http.get(Uri.parse("https://dummyjson.com/products"));
      bodyData=jsonDecode(apiResponse.body);
      print(bodyData);
      products=bodyData["products"];
      print(products.length);
      if(apiResponse.statusCode==200){
        return productClass.fromJson(bodyData);
      }else{
        throw Exception("failed to get data");
      }
    }
    catch(e){
      throw Exception(e);
    }
  }
  late final f1=getDetails();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.grey,
      appBar: AppBar(
        title: Text("product page",style: TextStyle(fontStyle: FontStyle.italic),),
        backgroundColor: Colors.blueGrey,
      ),
      extendBodyBehindAppBar: true,
      body:FutureBuilder(future: f1, builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }else if(snapshot.hasData){
          return SizedBox(
            height: 600,
            child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 0.8,
                    crossAxisCount: 2
                ),
            itemCount:products.length,
              itemBuilder: (BuildContext,index){
                  return Card(
                    elevation: 10,
                    child: InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductPage(product: products[index],
                          // title: products[index]["title"],
                          // id:products[index]["id"],
                          // category: products[index]["category"],
                          // price: products[index]["price"],
                          // description: products[index]["description"],
                          // images: products[index]["image"],
                        )));
                      },
                      child: Column(
                        children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(image: NetworkImage("${products[index]["images"][0]}"),
                                  fit: BoxFit.fill),
                                ),
                              ),
                            ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("${products[index]["title"]}".toString(),style: TextStyle(
                                    fontSize: 14,fontWeight: FontWeight.bold
                                  ),),
                                  SizedBox(height: 2),
                                  Text("category:${products[index]["category"]}".toString()),
                                  SizedBox(height:  2),
                                  Text("₹'${products[index]["price"]}".toString()),

                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
              }
              ),
          );
        }else{
          return Text("no data found");
        }
      })
    );
  }
}

class aim {
  String? image;
  String? text;

  aim(this.image,this.text);
}

List b= data.map((e)=>aim(e["image"], e["text"])).toList();

var data = [
  {"image":"assets/ms1.jpg"},
  {"image":"assets/es.jpg"},
  {"image":"assets/powder.jpg"},
  {"image":"assets/lipstick.jpg"},
  {"image":"assets/nailpolish.jpg"},
  {"image":"assets/ck.jpg"},
  {"image":"assets/coco.jpg"},
  {"image":"assets/jadore.jpg"},
  {"image":"assets/dolce.jpg"},
  {"image":"assets/bloom.jpg"},
  {"image":"assets/bed.jpg"},
  {"image":"assets/sofa.jpg"},
  {"image":"assets/chair.jpg"},
  {"image":"assets/chair2.jpg"},
  {"image":"assets/mirror.jpg"},
  {"image":"assets/ap.jpg"},
  {"image":"assets/beef.jpg","text":"fruit"},
  {"image":"assets/cat.jpg","text":"fruit"},
  {"image":"assets/chicken.jpg","text":"fruit"},
  {"image":"assets/oil.jpg","text":"fruit"},
  {"image":"assets/cucu.jpg","text":"fruit"},
  {"image":"assets/dog.jpg","text":"fruit"},
  {"image":"assets/egg.jpg","text":"fruit"},
  {"image":"assets/fish.jpg","text":"fruit"},
  {"image":"assets/pepper.jpg","text":"fruit"},
  {"image":"assets/green.jpg","text":"fruit"},
  {"image":"assets/honey.jpg","text":"fruit"},
  {"image":"assets/ice.jpg","text":"fruit"},
  {"image":"assets/drink.jpg","text":"fruit"},
  {"image":"assets/kiwi.jpg","text":"fruit"},

];


class productClass {
  List<Products>? products;
  int? total;
  int? skip;
  int? limit;

  productClass({this.products, this.total, this.skip, this.limit});

  productClass.fromJson(Map<String, dynamic> json) {
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
    total = json['total'];
    skip = json['skip'];
    limit = json['limit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    data['total'] = this.total;
    data['skip'] = this.skip;
    data['limit'] = this.limit;
    return data;
  }
}

class Products {
  int? id;
  String? title;
  String? description;
  String? category;
  double? price;
  double? discountPercentage;
  double? rating;
  int? stock;
  List<String>? tags;
  String? brand;
  String? sku;
  int? weight;
  Dimensions? dimensions;
  String? warrantyInformation;
  String? shippingInformation;
  String? availabilityStatus;
  List<Reviews>? reviews;
  String? returnPolicy;
  int? minimumOrderQuantity;
  Meta? meta;
  List<String>? images;
  String? thumbnail;

  Products(
      {this.id,
        this.title,
        this.description,
        this.category,
        this.price,
        this.discountPercentage,
        this.rating,
        this.stock,
        this.tags,
        this.brand,
        this.sku,
        this.weight,
        this.dimensions,
        this.warrantyInformation,
        this.shippingInformation,
        this.availabilityStatus,
        this.reviews,
        this.returnPolicy,
        this.minimumOrderQuantity,
        this.meta,
        this.images,
        this.thumbnail});

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    category = json['category'];
    price = json['price'];
    discountPercentage = json['discountPercentage'];
    rating = json['rating'];
    stock = json['stock'];
    tags = json['tags'].cast<String>();
    brand = json['brand'];
    sku = json['sku'];
    weight = json['weight'];
    dimensions = json['dimensions'] != null
        ? new Dimensions.fromJson(json['dimensions'])
        : null;
    warrantyInformation = json['warrantyInformation'];
    shippingInformation = json['shippingInformation'];
    availabilityStatus = json['availabilityStatus'];
    if (json['reviews'] != null) {
      reviews = <Reviews>[];
      json['reviews'].forEach((v) {
        reviews!.add(new Reviews.fromJson(v));
      });
    }
    returnPolicy = json['returnPolicy'];
    minimumOrderQuantity = json['minimumOrderQuantity'];
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
    images = json['images'].cast<String>();
    thumbnail = json['thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['category'] = this.category;
    data['price'] = this.price;
    data['discountPercentage'] = this.discountPercentage;
    data['rating'] = this.rating;
    data['stock'] = this.stock;
    data['tags'] = this.tags;
    data['brand'] = this.brand;
    data['sku'] = this.sku;
    data['weight'] = this.weight;
    if (this.dimensions != null) {
      data['dimensions'] = this.dimensions!.toJson();
    }
    data['warrantyInformation'] = this.warrantyInformation;
    data['shippingInformation'] = this.shippingInformation;
    data['availabilityStatus'] = this.availabilityStatus;
    if (this.reviews != null) {
      data['reviews'] = this.reviews!.map((v) => v.toJson()).toList();
    }
    data['returnPolicy'] = this.returnPolicy;
    data['minimumOrderQuantity'] = this.minimumOrderQuantity;
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    data['images'] = this.images;
    data['thumbnail'] = this.thumbnail;
    return data;
  }
}

class Dimensions {
  double? width;
  double? height;
  double? depth;

  Dimensions({this.width, this.height, this.depth});

  Dimensions.fromJson(Map<String, dynamic> json) {
    width = json['width'];
    height = json['height'];
    depth = json['depth'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['width'] = this.width;
    data['height'] = this.height;
    data['depth'] = this.depth;
    return data;
  }
}

class Reviews {
  int? rating;
  String? comment;
  String? date;
  String? reviewerName;
  String? reviewerEmail;

  Reviews(
      {this.rating,
        this.comment,
        this.date,
        this.reviewerName,
        this.reviewerEmail});

  Reviews.fromJson(Map<String, dynamic> json) {
    rating = json['rating'];
    comment = json['comment'];
    date = json['date'];
    reviewerName = json['reviewerName'];
    reviewerEmail = json['reviewerEmail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rating'] = this.rating;
    data['comment'] = this.comment;
    data['date'] = this.date;
    data['reviewerName'] = this.reviewerName;
    data['reviewerEmail'] = this.reviewerEmail;
    return data;
  }
}

class Meta {
  String? createdAt;
  String? updatedAt;
  String? barcode;
  String? qrCode;

  Meta({this.createdAt, this.updatedAt, this.barcode, this.qrCode});

  Meta.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    barcode = json['barcode'];
    qrCode = json['qrCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['barcode'] = this.barcode;
    data['qrCode'] = this.qrCode;
    return data;
  }
}
