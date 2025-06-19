import 'package:dio/dio.dart';
import 'package:fireabse/api/model.dart';
import 'package:flutter/material.dart';

class ApiUi extends StatefulWidget {
  const ApiUi({super.key});

  @override
  State<ApiUi> createState() => _ApiUiState();
}

class _ApiUiState extends State<ApiUi> {
  List<Item> posts =[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadPost();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('api'),
      ),
      body: Center(
        child: ListView.builder(itemCount: posts.length,itemBuilder: (context,index) {
          final item = posts[index];
          return ListTile(
            title: Text(item.title),
          );
        }),
      ),
    );
  }

  Future <List<Item>> fetchPost () async{
    final dio = Dio();
    try {
      final response = await dio.get('https://jsonplaceholder.typicode.com/posts');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Item.fromJson(json)).toList();
      } else {
        throw Exception('Failed one');
      }
    } catch (e){
      throw Exception('$e');
    }
  }
  Future<void> _loadPost() async {
    try {
      final Posts = await fetchPost();
setState(() {
  posts =Posts;
});
    } catch (e) {
      print('$e');
    }
  }
}
