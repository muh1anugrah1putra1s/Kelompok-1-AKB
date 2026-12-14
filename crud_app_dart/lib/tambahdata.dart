import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TambahDataPage extends StatefulWidget {
  TambahDataPage({Key? key}) : super(key: key);

  @override
  State<TambahDataPage> createState() => _TambahDataPageState();
}

class _TambahDataPageState extends State<TambahDataPage> {
  final formkey = GlobalKey<FormState>();
  TextEditingController nama = TextEditingController();
  TextEditingController nomor_ktp = TextEditingController();
  TextEditingController tempat_lahir = TextEditingController();
  TextEditingController tanggal_lahir = TextEditingController();
  TextEditingController jenis_kelamin = TextEditingController();
  TextEditingController no_hp = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController alamat = TextEditingController();
  TextEditingController program_studi = TextEditingController();

  Future _simpan() async {
    final respone = await http.post(
      Uri.parse('http://192.168.1.8/flutterapi/crudflutter/create.php'),
      body: {
        "nama": nama.text,
        "nomor_ktp": nomor_ktp.text,
        "tempat_lahir": tempat_lahir.text,
        "tanggal_lahir": tanggal_lahir.text,
        "jenis_kelamin": jenis_kelamin.text,
        "no_hp": no_hp.text,
        "email": email.text,
        "password": password.text,
        "alamat": alamat.text,
        "program_studi": program_studi.text,
      },
    );
    if (respone.statusCode == 200) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Data")),
      body: SingleChildScrollView(
        child: Form(
          key: formkey,
          child: Container(
            padding: const EdgeInsets.all(2),
            child: Column(
              children: [
                TextFormField(
                  controller: nama,
                  decoration: InputDecoration(
                    hintText: "nama",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "nama tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 2),
                TextFormField(
                  controller: nomor_ktp,
                  decoration: InputDecoration(
                    hintText: "nomor_ktp",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "nomor_ktp Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 2),
                TextFormField(
                  controller: tempat_lahir,
                  decoration: InputDecoration(
                    hintText: "tempat_lahir",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Nama Dosen Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 2),
                TextFormField(
                  controller: tanggal_lahir,
                  decoration: InputDecoration(
                    hintText: "tanggal_lahir",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "tanggal_lahir Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: jenis_kelamin,
                  decoration: InputDecoration(
                    hintText: "jenis_kelamin",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "jenis_kelamin Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: no_hp,
                  decoration: InputDecoration(
                    hintText: "no_hp",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "no_hp Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: email,
                  decoration: InputDecoration(
                    hintText: "email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "email Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: password,
                  decoration: InputDecoration(
                    hintText: "password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "password Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: alamat,
                  decoration: InputDecoration(
                    hintText: "alamat",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "alamat Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: program_studi,
                  decoration: InputDecoration(
                    hintText: "program_studi",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "program_studi Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 2),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromRGBO(5, 136, 250, 0.969),
                    foregroundColor: Color.fromRGBO(255, 255, 255, 0.965),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    if (formkey.currentState!.validate()) {
                      _simpan().then((value) {
                        if (value) {
                          final snackBar = SnackBar(
                            content: const Text('Data Berhasil Disimpan'),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        } else {
                          final snackBar = SnackBar(
                            content: const Text("Data gagal didimpan"),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        }
                      });
                    }
                  },
                  child: Text("Simpan"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
