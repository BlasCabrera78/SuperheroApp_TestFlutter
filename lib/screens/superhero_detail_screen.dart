import 'package:flutter/material.dart';
import 'package:superhero_app/data/model/superhero_detail_response.dart';

class SuperheroDetailScreen extends StatelessWidget {
  final SuperheroDetailResponse superhero;
  const SuperheroDetailScreen({super.key, required this.superhero});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Superheroe: ${superhero.name}")),
      body: Column(
        children: [
          Image.network(
            superhero.url,
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment(0, -0.6),
          ),
          Text(superhero.name, style: TextStyle(fontSize: 28)),
          Text(superhero.realname, style: TextStyle(fontSize: 28)),
          SizedBox(
            height: 130,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: double.parse(
                        superhero.powerstatsResponse.power,
                      ),
                      width: 20,
                      color: Colors.red,
                    ),
                    Text("Power"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: double.parse(
                        superhero.powerstatsResponse.combat,
                      ),
                      width: 20,
                      color: Colors.black,
                    ),
                    Text("Combat"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: double.parse(
                        superhero.powerstatsResponse.durability,
                      ),
                      width: 20,
                      color: Colors.deepOrange,
                    ),
                    Text("Durability"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: double.parse(
                        superhero.powerstatsResponse.intelligence,
                      ),
                      width: 20,
                      color: Colors.blue,
                    ),
                    Text("Intelligence"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: double.parse(
                        superhero.powerstatsResponse.speed,
                      ),
                      width: 20,
                      color: Colors.green,
                    ),
                    Text("Spedd"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: double.parse(
                        superhero.powerstatsResponse.strength,
                      ),
                      width: 20,
                      color: Colors.amber,
                    ),
                    Text("Strenght"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
