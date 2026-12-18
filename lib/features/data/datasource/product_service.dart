import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo_bloc_app/features/domain/model/product.dart';

class ProductService{
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  CollectionReference get _productRef => firestore.collection('products');


//get product
  Future<List<Product>> getAllProducts()async{
    try{
      final snapshot = await _productRef.get();
      return snapshot.docs.map((p){
        return Product.fromMap(p.data() as Map<String,dynamic>);
      }).toList();

    }catch(e){
      throw Exception('Failed to fetch products $e');
    }
  }

//add product
  Future<void> addProduct(Product product)async{
    try{
      await _productRef.doc(product.id).set(product.toMap());
    }catch(e){
      throw Exception('Failed to add product $e');
    }
  }

  //delete product
  Future<void>deleteProduct(String id)async{
    try{
      await _productRef.doc(id).delete();
    }catch(e){
      throw Exception('Failed to delete product $e');
    }
  }

  //toogle/isCompleted
  Future<void> toggleProduct(String id, bool value)async{
    try{
      await _productRef.doc(id).update({'isCompleted': value});
    }catch(e){
      throw Exception('Failed to toggle product $e');
    }
  }
}