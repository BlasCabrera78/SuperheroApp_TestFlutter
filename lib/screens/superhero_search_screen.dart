import 'package:flutter/material.dart';
import 'package:superhero_app/data/model/superhero_detail_response.dart';
import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:superhero_app/data/repository.dart';
import 'package:superhero_app/screens/superhero_detail_screen.dart';

class SuperheroSearchScreen extends StatefulWidget {
  const SuperheroSearchScreen({super.key});

  @override
  State<SuperheroSearchScreen> createState() => _SuperheroSearchScreenState();
}

class _SuperheroSearchScreenState extends State<SuperheroSearchScreen> {
  Future <SuperheroResponse?>? _superhero_info;
  Repository repository = Repository();
  bool _isTextEmpty = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Superhero Search"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(hintText: "Busca un Superheroe",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder()),
              onChanged: (text){
                setState(() {
                  _isTextEmpty = text.isEmpty;
                  _superhero_info = repository.fetchSuperHeroInfo(text);
                });
              },
            ),
          ),
          bodyList(_isTextEmpty)
        ],
      ),
    );
  }


FutureBuilder<SuperheroResponse?> bodyList(bool _isTextEmpty) {
  return FutureBuilder(
    future: _superhero_info,
    builder: (context, snapshot) {
      if(_isTextEmpty) {
        return Text("Introduce un nombre");
      }
      if (snapshot.connectionState == ConnectionState.waiting) {
        return CircularProgressIndicator();
      } else if (snapshot.hasError) {
        return Text("Ha habido un error ${snapshot.error}");
      } else if (snapshot.hasData) {
        var superheroList = snapshot.data?.result;
        return SizedBox(
          height: 500,
          child: ListView.builder(
            itemCount: superheroList?.length ?? 0,
            itemBuilder: (context, index) {
              if (superheroList != null) {
                return itemSuperHero(superheroList[index]);
              }
              return SizedBox(); // Widget vacío en vez de null
            },
          ),
        );
      } else {
        return Text("No hay resultados");
      }
    },
  );
}
Padding itemSuperHero (SuperheroDetailResponse item) => Padding(
  padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8, top: 8),
  child: GestureDetector(
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SuperheroDetailScreen(superhero: item))),
    child: Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: Colors.red),
      child: Column( children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(item.url,
           height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment(0 , -0.6)),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(item.name, style:  TextStyle( fontSize: 28, fontWeight: FontWeight.w300, color: Colors.white),),
        ),
      ],
    ),),
  ),
);
}