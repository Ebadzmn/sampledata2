import 'package:flutter/material.dart';

class Sample extends StatelessWidget {
  const Sample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expended'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Text('Recomended Combo' ,style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Card(
                  child: Container(
                    width: 152,
                    height: 183,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 16),
                              child: Container( height: 80 ,width: 80,child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.network('https://www.picturecorrect.com/wp-content/uploads/2016/03/food-breakfast-570x380.jpg',fit: BoxFit.cover,))),
                            ),
                            Positioned(
                              top: 20,
                              right: 5,
                              child: Icon(Icons.favorite, color: Colors.red),
                            ),
                          ],
                        ),
                        Text('Honey Lemon',style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('BDT 200'),
                              Icon(Icons.plus_one)
                            ],
                          ),
                        ),
                      ],
                    )
                  ),
                ),
              ),
            ],
          )
        ],
      )
    );
  }
}
