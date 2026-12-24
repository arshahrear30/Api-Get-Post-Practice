
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {

  Client http = Client();
  bool inProgress = false;

  final TextEditingController _productController = TextEditingController();
  final TextEditingController _productCodeController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  final TextEditingController _qtyController = TextEditingController();
  final TextEditingController _unitPriceController = TextEditingController();
  final TextEditingController _totalPriceController = TextEditingController();


  void addProduct() async {

    Uri uri = Uri.parse(
        "http://35.73.30.144:2008/api/v1/CreateProduct"); ///step 1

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
            content: Text('Created Successfully'),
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
  void dispose() {
    _productController.dispose();
    _productCodeController.dispose();
    _imageController.dispose();
    _qtyController.dispose();
    _unitPriceController.dispose();
    _totalPriceController.dispose();
    http.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Add Product"),
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8.0),

          child: Column(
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

              SizedBox(height: 10),

              TextFormField(
                controller: _productCodeController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Product Code",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: _imageController,
                decoration: InputDecoration(
                  hintText: "Image",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: _qtyController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Qty",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: _unitPriceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Unit Price",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: _totalPriceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Total Price",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 10),

              ElevatedButton(
                onPressed: inProgress ? null : addProduct,
                child: inProgress
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text("Add Product"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
