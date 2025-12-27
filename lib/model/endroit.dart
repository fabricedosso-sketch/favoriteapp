import 'dart:io';
import 'package:uuid/uuid.dart';

// Création d'une constante uuid qui sera utilisée pour générer des identifiants uniques
// Cette constante est en dehors de la classe pour être partagée par toutes les instances
const uuid = Uuid();

// Classe représentant un endroit favori, c'est le modèle de données
class Endroit {
  Endroit({
  /* Constructeur de la classe
       - nom est requis (required)
       - image et description sont aussi requis (required) (File? et String)
       - id est automatiquement généré via uuid.v4()
    */
    required this.nom,
    required this.image,
    required this.description,
    }) : id = uuid.v4();
  
  // Identifiant unique de l'endroit (généré automatiquement)
  final String id;

  // Nom de l'endroit
  final String nom;

  // Description de l'endroit
  final String description;

  /* Image de l'endroit (fichier)
   Le '?' indique que cette propriété peut être null */
  final File? image;
}
