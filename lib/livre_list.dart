
import 'package:flutter/material.dart';
import 'livre_details.dart';
import 'livre.dart';
import 'connexion.dart';

class LivreList extends StatefulWidget {
  const LivreList({super.key});
  @override
  State<LivreList> createState() => _LivreState();
}
class _LivreState extends State<LivreList> {
 List<Livre> livre = [
    Livre("a la recherche du bonheur", "charles yvest","https://pngimg.com/uploads/book/book_PNG51047.png", "ce livre parle de la vie de tout les jours"),
    Livre("le petit prince", "inconu","https://pngimg.com/uploads/book/book_PNG51047.png", "ce livre parle de ma vie de prince"),
    Livre("les misérables", "amadou keita","https://pngimg.com/uploads/book/book_PNG51047.png", "ce livre parle de la vie de tout les jours des etudianst"),
    Livre("le comte de monte cristo", "le menteur","https://pngimg.com/uploads/book/book_PNG51047.png", "ce livre parle de la vie des pauvres"),
    Livre("madame bovary", "sixseven","https://pngimg.com/uploads/book/book_PNG51047.png", "ce livre parle de la vie des riches"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste de livres"),
      ),
      body: ListView.builder(
        itemCount: livre.length,
        itemBuilder: (context, index){
          MaterialButton(
            onPressed:(){
               Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                              builder: (context) => const Connexion(),
                             )
                              );

            },

           child: Text("Deconnexion"),
                  color: Colors.teal,
                  textColor: Colors.white,);
          return InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => LivreDetails(livre: livre[index]),
                ),
              );
            },
            child: Card(
              elevation: 10,
              child: ListTile(
                leading: Image.network(livre[index].urlurl),
                title: Text(livre[index].nom),
                subtitle: Text(livre[index].auteur),
              ),
            ),
          );
        }
      ),
    );
  }
}
