import 'package:fireabse/design/model/list.dart';
import 'package:fireabse/design/model/product_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Sample2 extends StatelessWidget {
  const Sample2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(
        child: Column(
          children: [
           Expanded(
               child: Padding(
                 padding: const EdgeInsets.all(20.0),
                 child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                     crossAxisCount: 2,
                     mainAxisSpacing: 20,
                   crossAxisSpacing: 10,
                   childAspectRatio: 0.7
                 ),itemCount: productList.length, itemBuilder: (context,index) {
                   return PlantCard(productM: productList[index],);
                 },),
               )
           )
          ],
        ),
      )),
    );
  }
}

class PlantCard extends StatelessWidget {
  final ProductM productM;
  const PlantCard({super.key, required this.productM});

  @override
  Widget build(BuildContext context) {


    return CupertinoButton(
      padding: EdgeInsets.zero, // Remove default padding
      onPressed: () {},
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Image.network(
                      productM.imageUrl,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                        top: 30,
                        right: 20,
                        child: Icon(Icons.favorite)),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                productM.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );

  }
}

