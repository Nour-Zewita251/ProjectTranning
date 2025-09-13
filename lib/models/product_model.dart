import 'dart:convert';
class ProductModel{
  int ?id;
  double? price;
  String? title;
  String? description;
  String? category;
  String? image;
  Rating? rating;
 ProductModel(this.image,
     this.description,
     this.category,
     this.id,
     this.price,
     this.title
     );

 ProductModel.fromJson(Map<String, dynamic>json){
   id= json['id'];
   title= json['title'];
   price= json['price'];
   description= json[' description'];
   category= json['category'];
   image= json['image'];
   rating= json['rating'] != null? Rating.formJson(json['rating']):null;

 }
}

class Rating{
  int? rate;
  double? count;
  Rating(this.count, this.rate);
   Rating.formJson(Map<String, dynamic>json){
    rate=json['rate'];
    count=json['count'];
  }
}