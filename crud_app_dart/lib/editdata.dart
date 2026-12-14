import 'package:flutter/material.dart';

class EditData extends StatefulWidget {
  final Map<String, dynamic> data;
  EditData({required this.data});

  @override
  _EditDataState createState() => _EditDataState();
}

class _EditDataState extends State<EditData> {
  late TextEditingController _namaController;
  late TextEditingController _nomorKtpController;
  late TextEditingController _tempatLahirController;
  late TextEditingController _tanggalLahirController;
  late TextEditingController _jenisKelaminController;
  late TextEditingController _noHpController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _alamatController;
  late TextEditingController _programStudiController;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.data['nama']);
    _nomorKtpController = TextEditingController(text: widget.data['nomor_ktp']);
    _tempatLahirController =
        TextEditingController(text: widget.data['tempat_lahir']);
    _tanggalLahirController =
        TextEditingController(text: widget.data['tanggal_lahir']);
    _jenisKelaminController =
        TextEditingController(text: widget.data['jenis_kelamin']);
    _noHpController = TextEditingController(text: widget.data['no_hp']);
    _emailController = TextEditingController(text: widget.data['email']);
    _passwordController = TextEditingController(text: widget.data['password']);
    _alamatController = TextEditingController(text: widget.data['alamat']);
    _programStudiController =
        TextEditingController(text: widget.data['program_studi']);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nomorKtpController.dispose();
    _tempatLahirController.dispose();
    _tanggalLahirController.dispose();
    _jenisKelaminController.dispose();
    _noHpController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _alamatController.dispose();
    _programStudiController.dispose();
    super.dispose();
  }

  void saveData() {
    String nama = _namaController.text;
    String nomor_ktp = _nomorKtpController.text;
    String tempat_lahir = _tempatLahirController.text;
    String tanggal_lahir = _tanggalLahirController.text;
    String jenis_kelamin = _jenisKelaminController.text;
    String no_hp = _noHpController.text;
    String email = _emailController.text;
    String password = _passwordController.text;
    String alamat = _alamatController.text;
    String program_studi = _programStudiController.text;

    Map<String, dynamic> editedData = {
      'nama': nama,
      'nomor_ktp': nomor_ktp,
      'tempat_lahir': tempat_lahir,
      'tanggal_lahir': tanggal_lahir,
      'jenis_kelamin': jenis_kelamin,
      'no_hp': no_hp,
      'email': email,
      'password': password,
      'alamat': alamat,
      'program_studi': program_studi,
    };

    Navigator.pop(context, editedData);
  }

  void deleteData() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Konfirmasi"),
          content: Text("Apakah Anda yakin ingin menghapus data ini?"),
          actions: <Widget>[
            TextButton(
              child: Text("BATAL"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text("HAPUS"),
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context, null); // Menghapus data
              },
            ),
          ],
        );
      },
    );
  }

  Future<bool> _onWillPop() async {
    if (_namaController.text != widget.data['nama'] ||
        _nomorKtpController.text != widget.data['nomor_ktp'] ||
        _tempatLahirController.text != widget.data['tempat_lahir'] ||
        _tanggalLahirController.text != widget.data['tanggal_lahir'] ||
        _jenisKelaminController.text != widget.data['jenis_kelamin'] ||
        _noHpController.text != widget.data['no_hp'] ||
        _emailController.text != widget.data['email'] ||
        _passwordController.text != widget.data['password'] ||
        _alamatController.text != widget.data['alamat'] ||
        _programStudiController.text != widget.data['program_studi']) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Konfirmasi"),
            content:
                Text("Apakah Anda ingin keluar tanpa menyimpan perubahan?"),
            actions: <Widget>[
              TextButton(
                child: Text("BATAL"),
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
              ),
              TextButton(
                child: Text("KELUAR"),
                onPressed: () {
                  Navigator.of(context).pop(true);
                },
              ),
            ],
          );
        },
      );
      return false;
    } else {
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Edit Data'),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                TextFormField(
                  controller: _namaController,
                  decoration: InputDecoration(labelText: 'Nama'),
                ),
                TextFormField(
                  controller: _nomorKtpController,
                  decoration: InputDecoration(labelText: 'Nomor KTP'),
                ),
                TextFormField(
                  controller: _tempatLahirController,
                  decoration: InputDecoration(labelText: 'Tempat Lahir'),
                ),
                TextFormField(
                  controller: _tanggalLahirController,
                  decoration: InputDecoration(labelText: 'Tanggal Lahir'),
                ),
                TextFormField(
                  controller: _jenisKelaminController,
                  decoration: InputDecoration(labelText: 'Jenis Kelamin'),
                ),
                TextFormField(
                  controller: _noHpController,
                  decoration: InputDecoration(labelText: 'No. HP'),
                ),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(labelText: 'Email'),
                ),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(labelText: 'Password'),
                ),
                TextFormField(
                  controller: _alamatController,
                  decoration: InputDecoration(labelText: 'Alamat'),
                ),
                TextFormField(
                  controller: _programStudiController,
                  decoration: InputDecoration(labelText: 'Program Studi'),
                ),
                SizedBox(height: 20.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: saveData,
                      child: Text('Simpan'),
                    ),
                    ElevatedButton(
                      onPressed: deleteData,
                      style: ElevatedButton.styleFrom(primary: Colors.red),
                      child: Text('Hapus'),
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
