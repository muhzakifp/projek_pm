import 'package:flutter/material.dart';

class Struk extends StatelessWidget{
  final int noAntrean;
  final String nama;
  final String hp;
  final String catatan;
  final List<String> menuDipilih;
  final List <int> hargaDipilih;
  final List <int> jumlahPorsi;
  final bool bungkus;
  final int levelPedas;
  final String metodeBayar;
  final int totalBayar;

  const Struk({super.key, required this.noAntrean, required this.nama, required this.hp, required this.catatan,
  required this.menuDipilih, required this.hargaDipilih, required this.jumlahPorsi, 
  required this.bungkus, required this.levelPedas, required this.metodeBayar, required this.totalBayar});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Struk')),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(20.0),
          padding: const EdgeInsets.all(15.0),
          color: const Color.fromARGB(255, 240, 245, 242),
          child : Column(
            crossAxisAlignment: CrossAxisAlignment.start ,
            children: <Widget>[
              const Center(
                child: Text('STRUK PEMBAYARAN',
                style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                ),
              ),
              const Center(
                child:Text(
                  'AMBA RESTO 69',
                   style: TextStyle(fontSize: 14.0, fontStyle: FontStyle.italic),
                   textAlign: TextAlign.center,
                ),
              ),
              const Divider(), Container(height: 10.0),

              Container (
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  children: <Widget>[
                    const Center(
                      child: Text(
                      'Nomor Pesanan',
                      style: TextStyle(fontSize: 17.0, fontStyle: FontStyle.italic),
                      textAlign: TextAlign.center,
                      ),
                    ),  
                    Center(
                      child: Text(
                      '$noAntrean',
                      style: TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 24, 163, 8)),
                      textAlign: TextAlign.center,
                      ),
                    ),  
                  ],
                ),
              ),

              Text('Nama Customer : $nama', style: const TextStyle(fontSize: 15.0)),
              Text('Nomor HP Customer : $hp', style: const TextStyle(fontSize: 15.0)),
              Text('Metode Pembayaran : $metodeBayar', style: const TextStyle(fontSize: 15.0)),
              Text('Level Pedas : $levelPedas', style: const TextStyle(fontSize: 15.0)),
              Text('Catatan Customer : ${catatan.isEmpty ? "-" : catatan}', style: const TextStyle(fontSize: 15.0)),

              Container(height: 10.0), const Divider(), Container(height: 10.0),

              const Text(
                'Rincian Pesanan : ', style:TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
              ),
              Container(height: 8.0),

              for(int i=0;i<menuDipilih.length;i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0), 
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text('${menuDipilih[i]} -- ${jumlahPorsi[i]}x', style: const TextStyle(fontSize: 15.0)
                        ),
                      ),
                      Text(
                        'Rp ${hargaDipilih[i] * jumlahPorsi[i]}',
                          style: const TextStyle(fontSize: 15.0)
                      ),
                    ],
                  ),
                ),
              if(bungkus == true)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Bungkus', style: TextStyle(fontSize: 15.0)
                        ),
                      ),
                      Text('Rp 500', style: TextStyle(fontSize: 15.0)),
                    ],
                  ),
                ),

                Container(height: 10.0), const Divider(), Container(height: 10.0),

                Row(
                  children: <Widget>[
                    const Expanded(child: Text('TOTAL BAYAR',
                    style : TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold))),
                    Text('Rp $totalBayar',
                    style: const TextStyle(
                      fontSize: 18.0, fontWeight: FontWeight.bold, color : Color.fromARGB(255, 4, 128, 97),
                      ),
                    ),
                  ],
                ),
                Container(height: 25.0),

                Center(
                  child: ElevatedButton(
                    onPressed: ()=> Navigator.popUntil(context, (route)=> route.isFirst), child: const Text('Selesai - Silakan tunggu Pesanan anda ! ')),)
            ],
          )
        ),
      ),
    );
  }
}