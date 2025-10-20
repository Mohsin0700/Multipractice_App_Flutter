import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:multipractice_app/apps/json_conversions/models/user_model.dart';

class JsonToDartManualConversion extends StatefulWidget {
  const JsonToDartManualConversion({super.key});

  @override
  State<JsonToDartManualConversion> createState() =>
      _JsonToDartManualConversionState();
}

class _JsonToDartManualConversionState
    extends State<JsonToDartManualConversion> {
  final List<PostModel> posts = [];
  final dio = Dio();
  Future<List<PostModel>> fetchPosts() async {
    Response response = await dio.get(
      'https://jsonplaceholder.typicode.com/posts',
    );
    print('Response after hitting api ${response.data}');
    if (response.statusMessage == 'success') {
      posts.add(PostModel.fromJson(jsonDecode(response.data)));
    }
    return <PostModel>[];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Json to Dart Conversion')),
      body: FutureBuilder(
        future: fetchPosts(),
        builder: (context, snapshot) {
          if (snapshot.data == null) {
            return Center(child: Text('No Data'));
          }
          return ListView.builder(
            itemCount: snapshot.data?.length,
            itemBuilder: (ctx, idx) {
              return Text(snapshot.data?[idx].title ?? "No Title from server");
            },
          );
        },
      ),
    );
  }
}
