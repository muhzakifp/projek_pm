import 'package:flutter/material.dart';
import 'pemesanan.dart';


class Keranjang extends StatefulWidget{
  final List<String> menuDipilih;
  final List<int> hargaDipilih;
  final List <String> gambarDipilih;

  const Keranjang({super.key, required this.menuDipilih, required this.hargaDipilih, required this.gambarDipilih});

  @override
  KeranjangState createState() => KeranjangState();
}

class KeranjangState extends State<Keranjang> {
  List <int> jumlahPorsi = [];
  bool dibungkus = false;
  double levelPedas = 0.0;

  @override
  void initState(){
    super.initState();
    for(int i=0; i< widget.menuDipilih.length; i++){
      jumlahPorsi.add(1);
    }
  }

  void tambahkanPorsi(int i){
    setState(()=> jumlahPorsi[i]++);
  }

  void kuranginPorsi(int i){
    setState(() => jumlahPorsi[i]>1 ? jumlahPorsi[i]-- : 'Belum pesan');
  }

  void onSwitchBungkus(bool value){
    setState(() => dibungkus = value);
  }

  void sliderPedas(double value){
    setState(() => levelPedas = value);
  }

  int hitungSubtotal() {
    int total = 0;
    for (int i = 0; i<widget.menuDipilih.length; i++){
      total += widget.hargaDipilih[i] * jumlahPorsi[i];
    }
    dibungkus == true ? total += 500 : false; 
    return total;
  }

  void nextPemesanan(){
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context)=> Pemesanan(
          menuDipilih : widget.menuDipilih,
          hargaDipilih : widget.hargaDipilih,
          jumlahPorsi : jumlahPorsi,
          bungkus : dibungkus,
          levelPedas : levelPedas.round(),
          totalBayar : hitungSubtotal(),
        ))
    );
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang'),
      ),
      body : SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text('Atur Jumlah Porsi',
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
              Container(height: 10.0),

              for(int i = 0; i<widget.menuDipilih.length;i++)
              Column(
                children: <Widget>[
                    Row(
                      children: <Widget>[
                        Image.asset(
                          widget.gambarDipilih[i],
                          height: 50.0,
                          width: 50.0,
                          fit: BoxFit.cover,
                        ),
                        Container(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                widget.menuDipilih[i], style: const TextStyle(
                                  fontWeight: FontWeight.bold), 
                              ),
                              Text('Rp ${widget.hargaDipilih[i]}/Porsi'),
                              Text('Jumlah Porsi : ${jumlahPorsi[i]}x')
                            ],
                          )),
                        ElevatedButton(onPressed: () => kuranginPorsi(i), child: const Text('-')),
                        Container(width: 8.0,),
                        ElevatedButton(onPressed: () => tambahkanPorsi(i), child: const Text('+'))
                      ],
                    ),
                    const Divider(),
                  ],
                ),

                Container(height: 10.0),
                const Text('Opsi Tambahan : ', style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)
                ),

                SwitchListTile(
                  value: dibungkus, 
                  onChanged: (bool value)=> onSwitchBungkus(value),
                  title: const Text('Dibungkus (+Rp500)'),
                  secondary: const Icon(Icons.shopping_bag),
                  ),
                  const Divider(),
                  Container(height: 10.0,),
                  Text('Atur Level Pedas : ${levelPedas.round()}',
                  style: const TextStyle(
                    fontSize: 16.0, fontWeight: FontWeight.bold)
                  ),
                  Slider(
                    value: levelPedas,
                    onChanged: (double value) => sliderPedas(value),
                    min: 0.0,
                    max : 10.0
                  ),
                  const Divider(),

                  Container(height: 15.0,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context), 
                        child: const Text('Kembali')
                      ),
                      Container(width: 15.0,), ElevatedButton(onPressed: nextPemesanan, child: const Text('Lanjut Pemesanan')),
                    ],
                  )
                ]
              )
            ),
          ),
        );
      }
}