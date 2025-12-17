import 'package:flutter/material.dart';

import 'livre_list.dart';
class Connexion extends StatefulWidget{
  const Connexion ({super.key});

  @override
  State<Connexion> createState() => _ConnexionState();
}

class _ConnexionState extends State<Connexion>{
final controllerLogin = TextEditingController();
  final controllerPassword = TextEditingController();
 @override
 Widget build (BuildContext context){
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: Text("LIBRAIRIE MOBILE",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 20
        )
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "login",
            style: TextStyle(
              fontSize: 35,
              color: Colors.teal,
              fontWeight: FontWeight.bold 

            ),
          ),
          Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child:  Form(
            child: Column(
              children: [
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  controller: controllerLogin,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Entrer email",
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(), 
                  ),
                  onChanged: (String value){
                    
                  },
                  validator: (value){
                    return value!.isEmpty? "entrer une email" : null;
                  }
                ),
                SizedBox(height: 30,),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 15),
                 child: TextFormField(
                  keyboardType: TextInputType.visiblePassword,
                   controller: controllerPassword,
                  decoration: InputDecoration(
                    labelText: "Mot de passe",
                    hintText: "Entrer votre mot de passe",
                    prefixIcon: Icon(Icons.password),
                    border: OutlineInputBorder(), 
                  ),
                  onChanged: (String value){
                    
                  },
                  validator: (value){
                    return value!.isEmpty? "entrer une passe" : null;
                  }
                ),
                ),
                
                SizedBox(height: 30,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35),
                child: MaterialButton(
                  minWidth: double.infinity,
                  onPressed: (){
                    if (

                      (controllerLogin.text == "admin@gmail.com" && 
                      controllerPassword.text == "admin123")
                       )  {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                              builder: (context) => const LivreList(),
                              ),
                         );
                  } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('email ou mot de passe incorrect')),
                );
              }

                  },
                  child: Text("connexion"),
                  color: Colors.teal,
                  textColor: Colors.white,
                )
               )
              ],
            ),
            ),
         )
        ],
      ),
    ),

  );
 }
}