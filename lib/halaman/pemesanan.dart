import 'package:flutter/material.dart';
import 'struk.dart';
import 'dart:math';

class Pemesanan extends StatefulWidget{
  final List <String> menuDipilih;
  final List<int> hargaDipilih;
  final List<int> jumlahPorsi;
  final bool bungkus;
  final int levelPedas;
  final int totalBayar;

  const Pemesanan({super.key, required this.menuDipilih, required this.hargaDipilih, required this.jumlahPorsi, required this.bungkus, 
  required this.levelPedas, required this.totalBayar});

  @override
  PemesananState createState() => PemesananState();
}

class PemesananState extends State<Pemesanan>{
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  String namaCustomer = '';
  String noHp = '';
  String catatan = '';
  int? metodeBayar = 0;

  void pilihMetodeBayar(int? value){
    setState(()=> metodeBayar = value);
  }

  void validasiInput(){
    FormState? form = formkey.currentState;

    if(form != null){
      if(form.validate()){
        String teksMetode = metodeBayar == 0 ? 'Cash/Tunai' : 'QRIS';
        int nomorAntrean = Random().nextInt(100)+1;

      Navigator.push(context,
      MaterialPageRoute(
        builder: (context)=> Struk(
            noAntrean : nomorAntrean,
            nama: namaCustomer,
            hp: noHp,
            catatan: catatan,
            menuDipilih: widget.menuDipilih,
            hargaDipilih: widget.hargaDipilih,
            jumlahPorsi: widget.jumlahPorsi,
            bungkus: widget.bungkus,
            levelPedas: widget.levelPedas,
            metodeBayar: teksMetode,
            totalBayar: widget.totalBayar,
      )));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key :scaffoldKey,
      appBar: AppBar(
        title: const Text('Data Pemesanan'),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(15.0),
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text('Lengkapi Data Pemesanan',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)
                ),
                Container(height: 15.0),

                TextFormField(
                  decoration: const InputDecoration(
                    hintText: 'Nama Customer',
                    labelText: 'Nama Customer',
                    icon : Icon(Icons.person),
                    border : OutlineInputBorder(), 
                  ),
                  keyboardType: TextInputType.text,
                  onChanged: (String value) => setState(()=> namaCustomer = value),
                  validator: (String? value) {
                    if(value.toString().isEmpty){
                      return 'Isian nama tidak boleh kosong';
                    }
                    return null;
                  }
                ),
                Container(height: 12.0),

                TextFormField(
                  decoration: const InputDecoration(
                    hintText: 'Nomor HP Aktif Customer',
                    labelText: 'Nomor HP Aktif Customer',
                    icon : Icon(Icons.phone),
                    border : OutlineInputBorder(), 
                  ),
                  keyboardType: TextInputType.phone,
                  onChanged: (String value) => setState(()=> noHp = value),
                  validator: (String? value) {
                    if(value.toString().isEmpty){
                      return 'Isian nomor HP tidak boleh kosong';
                    }
                    return null;
                  }
                ),
                Container(height: 12.0),
                TextFormField(
                  decoration: const InputDecoration(
                    hintText: 'Catatan (Opsional)',
                    labelText: 'Catatan',
                    icon : Icon(Icons.note_add_sharp),
                    border : OutlineInputBorder(), 
                  ),
                  keyboardType: TextInputType.text,
                  onChanged: (String value) => setState(()=> catatan = value),
                ),
                Container(height: 12.0),
                const Divider(),
                Container(height: 10.0),

                const Text('Pilih Metode Pembayaran :',
                style: TextStyle(fontSize: 16.0, fontWeight:FontWeight.bold)
                ),
                Row(
                  children: <Widget> [
                    Radio<int>(
                      value: 0,
                      groupValue: metodeBayar,
                      onChanged: (int? value) => pilihMetodeBayar(value),
                    ),
                    Container(width: 8.0),
                    const Text('Tunai'),
                    ]),
                Row(
                  children: <Widget>[
                    Radio<int>(
                      value: 1,
                      groupValue: metodeBayar,
                      onChanged: (int? value)=> pilihMetodeBayar(value)
                    ),
                  Container(width: 8.0),
                  const Text('Qris'),
                  ]),
                  Text(
                    'Total Pembayaran : Rp ${widget.totalBayar}',
                    style: const TextStyle(
                      fontSize: 18.0, fontWeight: FontWeight.bold),  
                  ),
                  Container(height: 20.0),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: ()=> Navigator.pop(context),
                        child: const Text('Kembali'),
                      ),
                      Container(width: 15.0,),
                      ElevatedButton(onPressed: validasiInput, child: Text('Konfirmasi & Cetak Struk'))
                  ],)
              ],
            )),
        ),
      ),
    );
  }
}