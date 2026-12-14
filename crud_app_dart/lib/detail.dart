import 'package:flutter/material.dart';
import 'editdata.dart';

// ignore: must_be_immutable
class Detail extends StatefulWidget {
  List list;
  int index;
  Detail({Key? key, required this.index, required this.list}) : super(key: key);

  @override
  _DetailState createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  void navigateToEditData() async {
    final editedData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditData(data: widget.list[widget.index]),
      ),
    );
    if (editedData != null) {
      setState(() {
        widget.list[widget.index] = editedData;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.list[widget.index]['matakuliah']}"),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  "Nama: ${widget.list[widget.index]['nama']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Nomor KTP: ${widget.list[widget.index]['nomor_ktp']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Tempat Lahir: ${widget.list[widget.index]['tempat_lahir']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Tanggal Lahir: ${widget.list[widget.index]['tanggal_lahir']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Jenis Kelamin: ${widget.list[widget.index]['jenis_kelamin']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "No. HP: ${widget.list[widget.index]['no_hp']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Email: ${widget.list[widget.index]['email']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Password: ${widget.list[widget.index]['password']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Alamat: ${widget.list[widget.index]['alamat']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Program Studi: ${widget.list[widget.index]['program_studi']}",
                  style: TextStyle(fontSize: 18.0),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30.0),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    ElevatedButton(
                      child: Text("EDIT"),
                      style: ElevatedButton.styleFrom(
                        primary: Colors.green,
                      ),
                      onPressed: navigateToEditData,
                    ),
                    SizedBox(width: 20.0),
                    ElevatedButton(
                      child: Text("DELETE"),
                      style: ElevatedButton.styleFrom(
                        primary: Colors.red,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
