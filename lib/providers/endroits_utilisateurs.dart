import 'dart:io';
import 'package:favoriteapp/model/endroit.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// StateNotifier qui gère la liste des endroits favoris de l'utilisateur
/* StateNotifier<List<Endroit>> signifie :
    - C'est un gestionnaire d'état (StateNotifier)
    - L'état géré est une liste d'objets Endroit (List<Endroit>)
*/
class EndroitsUtilisateurs extends StateNotifier<List<Endroit>> {
  /* Constructeur : initialise l'état avec une liste vide
   const [] = liste vide immuable */
  EndroitsUtilisateurs() : super(const []);

  /* Méthode pour ajouter un nouvel endroit à la liste avec des paramètres comme :
    - nom : le nom de l'endroit à ajouter
    - description : la description de l'endroit à ajouter
    - image : l'image de l'endroit à ajouter

    Cette méthode :
    - Crée un nouvel objet Endroit
    - L'ajoute au début de la liste existante
    - Met à jour l'état (déclenche la reconstruction des widgets qui écoutent)
  */
  void ajoutendroit(String nom, String description, {File? image}) {
    final nouveauEndroit = Endroit(
      nom: nom,
      description: description,
      image: image,
    );
    state = [nouveauEndroit, ...state];
  }
}

/* Provider global qui expose EndroitsUtilisateurs à toute l'application 
  StateNotifierProvider<EndroitsUtilisateurs, List<Endroit>> signifie :
    - C'est un provider pour un StateNotifier de type EndroitsUtilisateurs
    - L'état exposé est une liste d'objets Endroit (List<Endroit>)
    
  Elle fonctionne comme suit :
  StateNotifierProvider<GestionnaireEtat, TypeDeLEtat>
   - EndroitsUtilisateurs : la classe qui gère l'état
   - List<Endroit> : le type de l'état (une liste d'endroits)
  (ref) => EndroitsUtilisateurs() : fonction qui crée une instance du gestionnaire d'état
*/
final endroitsprovider =
    StateNotifierProvider<EndroitsUtilisateurs, List<Endroit>>(
  (ref) => EndroitsUtilisateurs(),
);
