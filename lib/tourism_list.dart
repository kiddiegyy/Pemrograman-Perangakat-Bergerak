import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pemrograman_perangkat_bergerak/models/tourism_place.dart';
import 'provider/done_tourism_provider.dart';
import 'detail_screen.dart';
import 'list_item.dart';

class TourismList extends StatefulWidget {
  const TourismList({Key? key}) : super(key: key);

  @override
  _TourismListState createState() => _TourismListState();
}

class _TourismListState extends State<TourismList> {
  final List<TourismPlace> tourismPlaceList = [
    TourismPlace(
      name: 'Surabaya Submarine Monument',
      location: 'Jl Pemuda',
      imageAsset: 'assets/images/monkasel.jpg',
      description:
          'The Surabaya Submarine Monument (Monkasel) is a unique historical attraction in Surabaya, Indonesia, featuring a real submarine called KRI Pasopati 410 that once served in the Indonesian Navy. Located in the city center, this monument allows visitors to explore the inside of the submarine and see important areas such as the control room, crew quarters, and torpedo section. It provides a clear and educational insight into naval history and the life of sailors, making it an interesting place for both tourists and students.',
      imageGallery: [
        'assets/images/monkasel1.jpg',
        'assets/images/monkasel2.jpg',
        'assets/images/monkasel3.jpg',
      ],
    ),
    TourismPlace(
      name: 'Kelenteng Sanggar Agung',
      location: 'Kenjeran',
      imageAsset: 'assets/images/klenteng.jpg',
      description:
          'Kelenteng Sanggar Agung adalah tempat ibadah umat Tionghoa yang terletak di tepi pantai Kenjeran, Surabaya.\n\n'
          'Kelenteng ini dikenal dengan patung Dewi Kwan Im setinggi 20 meter yang megah menghadap lautan, menjadikannya salah satu ikon wisata religi dan budaya di Surabaya.\n\n'
          'Selain berdoa, pengunjung juga dapat menikmati pemandangan pantai dan arsitektur khas Tionghoa yang indah.',
      imageGallery: ['assets/images/klenteng.jpg'],
    ),
    TourismPlace(
      name: 'House of Sampoerna',
      location: 'Krembangan Utara',
      imageAsset: 'assets/images/sampoerna.jpg',
      description:
          'House of Sampoerna adalah museum dan galeri seni yang berlokasi di bangunan bergaya kolonial Belanda peninggalan abad ke-19.\n\n'
          'Tempat ini menyimpan sejarah panjang industri rokok kretek Sampoerna, mulai dari peralatan produksi tradisional hingga koleksi foto bersejarah.\n\n'
          'Tersedia juga kafe dan toko suvenir, serta tur bus keliling kota Surabaya yang berangkat dari sini.',
      imageGallery: ['assets/images/sampoerna.jpg'],
    ),
    TourismPlace(
      name: 'Tugu Pahlawan',
      location: 'Alun-alun Contong',
      imageAsset: 'assets/images/pahlawan.jpg',
      description:
          'Tugu Pahlawan adalah monumen ikonik setinggi 41,15 meter yang dibangun untuk memperingati pertempuran heroik 10 November 1945 di Surabaya.\n\n'
          'Di bawah tugu terdapat Museum 10 November yang menampilkan diorama, foto, dan artefak perjuangan arek-arek Suroboyo melawan penjajah.\n\n'
          'Tempat ini menjadi simbol keberanian dan semangat juang rakyat Indonesia dalam mempertahankan kemerdekaan.',
      imageGallery: ['assets/images/pahlawan.jpg'],
    ),
    TourismPlace(
      name: 'Patung Suro Boyo',
      location: 'Wonokromo',
      imageAsset: 'assets/images/sby.jpg',
      description:
          'Patung Suro Boyo adalah ikon resmi kota Surabaya yang menggambarkan seekor ikan hiu (suro) dan buaya (boyo) yang sedang bertarung.\n\n'
          'Patung ini melambangkan keberanian, kekuatan, dan semangat pantang menyerah warga Surabaya.\n\n'
          'Berlokasi di depan Kebun Binatang Surabaya, patung ini menjadi spot foto favorit wisatawan yang berkunjung ke kota Pahlawan.',
      imageGallery: ['assets/images/sby.jpg'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tourismPlaceList.length,
      itemBuilder: (context, index) {
        final TourismPlace place = tourismPlaceList[index];

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return DetailScreen(place: place);
                },
              ),
            );
          },

          child: Consumer<DoneTourismProvider>(
            builder: (context, DoneTourismProvider data, widget) {
              return ListItem(
                place: place,
                isDone: data.doneTourismPlaceList.contains(place),
                onCheckboxClick: (bool? value) {
                  Provider.of<DoneTourismProvider>(
                    context,
                    listen: false,
                  ).complete(place, value!);
                },
              );
            },
          ),
        );
      },
    );
  }
}
