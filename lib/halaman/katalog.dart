import 'package:flutter/material.dart';
import 'keranjang.dart';

class Katalog extends StatefulWidget{
  const Katalog({super.key});

  @override
  KatalogState createState() => KatalogState();
}

class KatalogState extends State<Katalog>{
  GlobalKey <FormState> formKey = GlobalKey<FormState>();

  String namaCustomer = '';
  String catatan = '';

  final List <String> daftarMenu = ['Nasi Goreng','Mie Ayam', 'Sate', 'Bakso','Nasi Rames','Soto','Es Teh Manis','Kopi Hitam','Kopi Susu','Air Bening','Matcha'];
  final List <int> daftarHarga = [5000,12000,7000,15000,10000,12000,3000,5000,5000,0,15000];
  final List<String> gambarMenu = [
    'assets/images/nasi_goreng.png',
    'assets/images/mie_ayam.png',
    'assets/images/sate.png',
    'assets/images/bakso.png',
    'assets/images/nasi_rames.png',
    'assets/images/soto.png',
    'assets/images/es_teh.png',
    'assets/images/kopi_hitam.png',
    'assets/images/kopi_susu.png',
    'assets/images/air_bening.png',
    'assets/images/matcha.png'

  ];
  List <bool?> menuDipilih = [false,false,false,false,false,false,false,false,false,false,false];

  void nasiGoreng(bool? value){
    setState(() {
      menuDipilih[0] = value;
    });
  }
  void mieAyam(bool? value){
    setState(() {
      menuDipilih[1] = value;
    });
  }
  void sate(bool? value){
    setState(() {
      menuDipilih[2] = value;
    });
  }
  void bakso(bool? value){
    setState(() {
      menuDipilih[3] = value;
    });
  }
  void nasiRames(bool? value){
    setState(() {
      menuDipilih[4] = value;
    });
  }
  void soto(bool? value){
    setState(() {
      menuDipilih[5] = value;
    });
  }
  void esTehManis(bool? value){
    setState(() {
      menuDipilih[6] = value;
    });
  }
  void kopiHitam(bool? value){
    setState(() {
      menuDipilih[7] = value;
    });
  }
  void kopiSusu(bool? value){
    setState(() {
      menuDipilih[8] = value;
    });
  }
  void airPutih(bool? value){
    setState(() {
      menuDipilih[9] = value;
    });
  }
  void matcha(bool? value){
    setState(() {
      menuDipilih[10] = value;
    });
  }

  void nextKeranjang(){
    List<String> menuTerpilih = [];
    List<int> hargaTerpilih = [];
    List <String> gambarTerpilih = [];

    if(menuDipilih[0] == true){
      menuTerpilih.add(daftarMenu[0]);
      hargaTerpilih.add(daftarHarga[0]);
      gambarTerpilih.add(gambarMenu[0]);
    }if(menuDipilih[1]==true){
      menuTerpilih.add(daftarMenu[1]);
      hargaTerpilih.add(daftarHarga[1]);
      gambarTerpilih.add(gambarMenu[1]);
    }if(menuDipilih[2]==true){
      menuTerpilih.add(daftarMenu[2]);
      hargaTerpilih.add(daftarHarga[2]);
      gambarTerpilih.add(gambarMenu[2]);
    }if(menuDipilih[3]==true){
      menuTerpilih.add(daftarMenu[3]);
      hargaTerpilih.add(daftarHarga[3]);
      gambarTerpilih.add(gambarMenu[3]);
    }if(menuDipilih[4]==true){
      menuTerpilih.add(daftarMenu[4]);
      hargaTerpilih.add(daftarHarga[4]);
      gambarTerpilih.add(gambarMenu[4]);
    }if(menuDipilih[5]==true){
      menuTerpilih.add(daftarMenu[5]);
      hargaTerpilih.add(daftarHarga[5]);
      gambarTerpilih.add(gambarMenu[5]);
    }if(menuDipilih[6]==true){
      menuTerpilih.add(daftarMenu[6]);
      hargaTerpilih.add(daftarHarga[6]);
      gambarTerpilih.add(gambarMenu[6]);
    }if(menuDipilih[7]==true){
      menuTerpilih.add(daftarMenu[7]);
      hargaTerpilih.add(daftarHarga[7]);
      gambarTerpilih.add(gambarMenu[7]);
    }if(menuDipilih[8]==true){
      menuTerpilih.add(daftarMenu[8]);
      hargaTerpilih.add(daftarHarga[8]);
      gambarTerpilih.add(gambarMenu[8]);
    }if(menuDipilih[9]==true){
      menuTerpilih.add(daftarMenu[9]);
      hargaTerpilih.add(daftarHarga[9]);
      gambarTerpilih.add(gambarMenu[9]);
    }if(menuDipilih[10]==true){
      menuTerpilih.add(daftarMenu[10]);
      hargaTerpilih.add(daftarHarga[10]);
      gambarTerpilih.add(gambarMenu[10]);
    }
    if(menuTerpilih.isEmpty){
      SnackBar notif = SnackBar(content: Text('Pilih minimal 1 menu makanan & minuman !!'));
      ScaffoldMessenger.of(context).showSnackBar(notif);
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context)=> Keranjang(
        menuDipilih : menuTerpilih,
        hargaDipilih : hargaTerpilih,
        gambarDipilih : gambarTerpilih,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Menu'),
      ),
      body : SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(
                child:  Text ('AMBA RESTO 69', textAlign : TextAlign.center,style : TextStyle(fontSize: 25.0,fontWeight: FontWeight.bold)), 
              ),
              const Divider(),
              const Text('Daftar Menu Makanan & Minuman', style : TextStyle(fontSize: 18.0,fontWeight: FontWeight.bold),
              ),
              Container(height: 10.0),
              const Divider(),
              
              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[0], 
                  onChanged: (bool? value) => nasiGoreng(value)),
                  Image.asset(gambarMenu[0],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[0],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[0]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

               Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[1], 
                  onChanged: (bool? value) => mieAyam(value)),
                  Image.asset(gambarMenu[1],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[1],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[1]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[2], 
                  onChanged: (bool? value) => sate(value)),
                  Image.asset(gambarMenu[2],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[2],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[2]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[3], 
                  onChanged: (bool? value) => bakso(value)),
                  Image.asset(gambarMenu[3],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[3],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[3]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[4], 
                  onChanged: (bool? value) => nasiRames(value)),
                  Image.asset(gambarMenu[4],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[4],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[4]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[5], 
                  onChanged: (bool? value) => soto(value)),
                  Image.asset(gambarMenu[5],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[5],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[5]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[6], 
                  onChanged: (bool? value) => esTehManis(value)),
                  Image.asset(gambarMenu[6],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[6],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[6]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[7], 
                  onChanged: (bool? value) => kopiHitam(value)),
                  Image.asset(gambarMenu[7],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[7],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[7]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[8], 
                  onChanged: (bool? value) => kopiSusu(value)),
                  Image.asset(gambarMenu[8],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[8],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[8]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[9], 
                  onChanged: (bool? value) => airPutih(value)),
                  Image.asset(gambarMenu[9],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[9],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[9]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),

              Row(
                children: <Widget>[
                  Checkbox(value: menuDipilih[10], 
                  onChanged: (bool? value) => matcha(value)),
                  Image.asset(gambarMenu[10],height: 60.0,width: 60.0, fit: BoxFit.cover),
                  Container(width: 10.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(daftarMenu[10],
                        style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        Text('Rp ${daftarHarga[10]}'),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(),
              
              Container(height: 20.0),
              Center(
                child: ElevatedButton(
                onPressed: nextKeranjang, 
                child:const Text('Tambah Ke Keranjang') ),
              )
            ],
          ),
        ),
      )
    );
  } 
}