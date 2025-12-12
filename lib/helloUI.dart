import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hello_world/contract_linking.dart'; // Assurez-vous que ce chemin est correct

class HelloUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // On récupère l'état de notre contrat via le Provider
    var contractLink = Provider.of<ContractLinking>(context);
    
    TextEditingController yourNameController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text("Hello World Dapp"),
        centerTitle: true,
        backgroundColor: Colors.cyan,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: contractLink.isLoading
              ? CircularProgressIndicator() // Montre un chargement si on attend la blockchain
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Hello ",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 30),
                          ),
                          Text(
                            contractLink.deployedName, // Affiche le nom venant de la Blockchain
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                                color: Colors.cyan),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 30),
                        child: TextField(
                          controller: yourNameController,
                          decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Votre Nom",
                              hintText: "Quel est votre nom ?",
                              icon: Icon(Icons.person)),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 30),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green, 
                            padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15)
                          ),
                          child: Text(
                            'Envoyer à la Blockchain',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                          onPressed: () {
                            // Appel de la fonction pour changer le nom
                            contractLink.setName(yourNameController.text);
                            yourNameController.clear();
                          },
                        ),
                      )
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}