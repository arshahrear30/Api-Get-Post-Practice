import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:xylophone/presentation/ui/widget/product_info.dart';

import '../../../data/model/product_model.dart';
import 'add_product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Client http = Client();
  ProductModel productModel = ProductModel(); ///step3.1 productModel ei object e data niya aschi
  bool inProgress = false;


  final TextEditingController _productController = TextEditingController();
  final TextEditingController _productCodeController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  final TextEditingController _qtyController = TextEditingController();
  final TextEditingController _unitPriceController = TextEditingController();
  final TextEditingController _totalPriceController = TextEditingController();


  Future<void> getAllProducts() async {



    /// step 1
    Uri uri=Uri.parse("http://35.73.30.144:2008/api/v1/ReadProduct");

    /// step 2
    Response response = await http.get(uri); //somoy sappekko bepar tai await ..

    productModel = ProductModel.fromJson(jsonDecode(response.body)); /// step 3.2 human readable korchi
    print(response.body);


    inProgress = false;
    setState(() {

    });

  }

  Future<void> deleteProducts(String id) async {

    inProgress = true;
    setState(() {

    });

    /// step 1
    Uri uri=Uri.parse("http://35.73.30.144:2008/api/v1/DeleteProduct/$id");

    /// step 2
    Response response = await http.get(uri); //somoy sappekko bepar tai await ..

    //productModel = ProductModel.fromJson(jsonDecode(response.body)); /// step 3.2 human readable korchi
    //print(response.body);




  }







  void updateProduct(String id) async {

    Uri uri = Uri.parse(
        "http://35.73.30.144:2008/api/v1/UpdateProduct/$id "); ///step 1


    setState(() {
      inProgress = true;
    });

    try {
      ///step 2
      Response response = await http.post(
        uri,
        headers: {///step 3 .. post api ketrey headers add koro
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "ProductName": _productController.text,
          "ProductCode": int.parse(_productCodeController.text),
          "Img": _imageController.text,
          "Qty": int.parse(_qtyController.text),
          "UnitPrice": int.parse(_unitPriceController.text),
          "TotalPrice": int.parse(_totalPriceController.text),
        }),
      );

      final responseJson = jsonDecode(response.body);

      if (responseJson['status'] == 'success') {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Update Successfully'),
            backgroundColor: Colors.green,
          ),
        );

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed'),
            backgroundColor: Colors.red,
          ),
        );

      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );

    } finally {

      setState(() {
        inProgress = false;
      });

    }
  }












  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CRUD App"),
        backgroundColor: Colors.blue,

      ),

      body: Padding(
        padding: const EdgeInsets.all(4.0),



        child: inProgress == false ? Center(child: CircularProgressIndicator()) : ListView.builder(
            itemCount: productModel.data?.length ,
            itemBuilder:  (context,index){

          return SizedBox(
            height: 350,
            width: double.infinity,
            child: Card(
              color: Colors.grey.shade300,
              child: Padding(
                padding: const EdgeInsets.all(15.0),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductInfo(productTitle: 'Product Name : ${productModel.data?[index].productName }', fontSize: 24, fontWeight: FontWeight.w700),
                    ProductInfo(productTitle: 'Product code : ${productModel.data?[index].productCode }', fontSize: 18, fontWeight: FontWeight.w700),
                    ProductInfo(productTitle: 'Image : ${productModel.data?[index].img }', fontSize: 18, fontWeight: FontWeight.w700),
                    ProductInfo(productTitle: 'Qty Price: ${productModel.data?[index].qty }', fontSize: 18, fontWeight: FontWeight.w700),
                    ProductInfo(productTitle: 'Unit Price: ${productModel.data?[index].unitPrice }', fontSize: 18, fontWeight: FontWeight.w700),
                    ProductInfo(productTitle: 'Total Price: ${productModel.data?[index].totalPrice }', fontSize: 18, fontWeight: FontWeight.w700),

                    SizedBox(height: 17,),

                    Row(
                      //   mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(onPressed: (){

                          showDialog(context: context, builder: (context){
                            return AlertDialog(

                              title: Text('Update product details'),

                              content: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [

                                    TextFormField(
                                      controller: _productController,
                                      decoration: InputDecoration(
                                        hintText: "Product Name",
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),

                                      ),
                                    ),
                                    SizedBox(height: 10,),

                                    TextFormField(
                                      controller: _productCodeController,
                                      decoration: InputDecoration(
                                        hintText: "Product Code",
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10,),


                                    TextFormField(
                                      controller: _imageController,
                                      decoration: InputDecoration(
                                        hintText: "Image",
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10,),

                                    TextFormField(
                                      controller: _qtyController,
                                      decoration: InputDecoration(
                                        hintText: "Qty",
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10,),

                                    TextFormField(
                                      controller: _unitPriceController,
                                      decoration: InputDecoration(
                                        hintText: "Unit Price",
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10,),

                                    TextFormField(
                                      controller: _totalPriceController,
                                      decoration: InputDecoration(
                                        hintText: "Total Price",
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10,),

                                    ElevatedButton(onPressed: (){

                                      updateProduct(productModel.data![index].id!.toString());
                                      getAllProducts();
                                      Navigator.pop(context);
                                      _productController.clear();
                                      _productCodeController.clear();
                                      _imageController.clear();
                                      _qtyController.clear();
                                      _unitPriceController.clear();
                                      _totalPriceController.clear();





                                    }, child: Text("Update Product"))


                                  ],

                                ),
                              ),

                            );

                          });

                        }, icon: Icon(Icons.edit)),
                        SizedBox(width: 4,),
                        IconButton(onPressed: (){
                          showDialog(context: context, builder: (context){
                            return AlertDialog(

                              title: Text('Are you sure for delete?'),

                              content: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [

                                  TextButton(onPressed: (){
                                    Navigator.pop(context);
                                  }, child: Text('No')),

                                  TextButton(onPressed: (){

                                    deleteProducts(productModel.data![index].id!.toString());
                                    getAllProducts();
                                    Navigator.pop(context);


                                  }, child: Text('Yes')),

                                ],

                              ),

                            );

                          });

                        }, icon: Icon(Icons.delete)),
                      ],)


                  ],
                ),

              ),
            ),
          );


        }),
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: (){

          Navigator.push(context, MaterialPageRoute(builder: (context)=> AddProductScreen()));

        },

      ),

    );
  }
}
