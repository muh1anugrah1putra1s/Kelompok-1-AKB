// ignore_for_file: prefer_const_constructors

import 'dart:convert';
import 'package:crud_app_dart/tambahdata.dart';
import 'package:crud_app_dart/detail.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  List _listdata = [];

  bool _isloading = true;
  Future _getdata() async {
    try {
      final respone = await http
          .get(Uri.parse('http://192.168.1.8/flutterapi/crudflutter/read.php'));
      if (respone.statusCode == 200) {
        print(respone.body);
        final data = jsonDecode(respone.body);
        setState(() {
          _listdata = data;
          _isloading = false;
        });
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    _getdata();
    print(_listdata.length);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(0, 0, 0, 0.965),
      appBar: AppBar(
        title: Text("APP KELOMPOK 1"),
        foregroundColor: Color.fromRGBO(0, 0, 0, 0.965),
        backgroundColor: Color.fromRGBO(1, 141, 255, 0.965),
      ),
      body: _isloading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: _listdata.length,
              itemBuilder: ((context, index) {
                return Card(
                  child: new GestureDetector(
                    onTap: () =>
                        Navigator.of(context).push(new MaterialPageRoute(
                      builder: (BuildContext context) =>
                          new Detail(list: _listdata, index: index),
                    )),
                    child: ListTile(
                      title: Text(_listdata[index]["daftar"]),
                      subtitle: Text(_listdata[index]["maba"]),
                    ),
                  ),
                );
              })),
      floatingActionButton: FloatingActionButton(
          child: Text(
            "+",
            style: TextStyle(fontSize: 28),
          ),
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: ((context) => TambahDataPage())));
          }),
    );
  }
}
