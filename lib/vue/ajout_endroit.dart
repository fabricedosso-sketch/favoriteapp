import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:favoriteapp/widgets/image_prise.dart';
import 'package:favoriteapp/providers/endroits_utilisateurs.dart';

// Page permettant d'ajouter un nouvel endroit 
//ConsumerStatefulWidget : combine StatefulWidget + accès aux providers Riverpod
class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

/// État de la page d'ajout
/// ConsumerState donne accès à 'ref' pour interagir avec les providers
class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  // Contrôleur pour gérer le contenu du champ de texte
  final _nomController = TextEditingController();
  final _descriptionController = TextEditingController();
  // Variable pour stocker l'image sélectionnée
  File? _imageSelectionnee;

  /// Méthode appelée quand le widget est supprimé de l'arbre
  /// IMPORTANT : toujours libérer les ressources (dispose) pour éviter les fuites mémoire
  @override
  void dispose() {
    _nomController.dispose(); // Libère la mémoire utilisée par le contrôleur
    super.dispose();
  }

  /// Méthode pour enregistrer un nouvel endroit
  void _enregistreendroit() {
    // Récupérer le texte et supprimer les espaces au début/fin
    final nomsaisi = _nomController.text.trim();
    final descriptionsaisi = _descriptionController.text.trim();

    // Validation : vérifier que le nom n'est pas vide
    if (nomsaisi.isEmpty || descriptionsaisi.isEmpty || _imageSelectionnee == null) {
      // Afficher un message d'erreur si le champ est vide
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Veuillez remplir tous les champs et sélectionner une image.',
            style: GoogleFonts.dmSans(
              textStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold
                ),
            ),
          ),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
      return; // Arrêter l'exécution de la méthode
    }

    // Accéder au provider et appeler la méthode ajoutendroit
    ref
    .read(endroitsprovider.notifier)
    .ajoutendroit(
      nomsaisi, 
      descriptionsaisi, 
      image: _imageSelectionnee!
    );

    // Fermer la page et retourner à l'écran précédent
    // pop() retire la page actuelle de la pile de navigation
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Barre d'application
      appBar: AppBar(
        backgroundColor: Colors.amber,
        iconTheme: const IconThemeData(
          color: Colors.white
        ),
        titleTextStyle: const TextStyle(
          color: Colors.white,
        ),
        title:  Text(
          'Ajouter',
          style: GoogleFonts.dmSans(
            textStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            ),
          ),
        ),
      ),
      
      // Corps de la page
      // SingleChildScrollView : permet de scroller si le clavier prend trop de place
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Instructions pour l'utilisateur
              Text(
                'Informations sur l\'endroit',
                style: GoogleFonts.dmSans(
                  textStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'Remplissez les informations ci-dessous pour ajouter votre endroit favori',
                style: GoogleFonts.dmSans(
                  textStyle: TextStyle(
                      color: Colors.grey[600],
                    ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Champ de saisie pour le nom de l'endroit
              TextField(
                controller: _nomController, // Lie le contrôleur au TextField
                decoration: InputDecoration(
                  labelText: 'Nom de l\'endroit',
                  labelStyle: GoogleFonts.dmSans(
                    textStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                    ),
                  ),
                  hintText: 'Ex: Tour Eiffel, Plage de Assinie...',
                  hintStyle: GoogleFonts.dmSans(
                    textStyle: TextStyle(
                      color: Colors.grey[500],
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                ),
                // Type de clavier adapté au texte
                keyboardType: TextInputType.text,
                // Capitalise automatiquement la première lettre de chaque phrase
                textCapitalization: TextCapitalization.sentences,
                // Action du bouton du clavier (ici : "Terminé")
                textInputAction: TextInputAction.done,
                // Quand l'utilisateur appuie sur "Terminé" sur le clavier
                onSubmitted: (_) => _enregistreendroit(),
              ),

              const SizedBox(height: 16),

              // Champ de saisie pour la description de l'endroit
              TextField(
                controller: _descriptionController, // Lie le contrôleur au TextField
                decoration: InputDecoration(
                  labelText: 'Description de l\'endroit',
                  labelStyle: GoogleFonts.dmSans(
                    textStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                    ),
                  ),
                  hintText: 'Ex: La ville est super chic...',
                  hintStyle: GoogleFonts.dmSans(
                    textStyle: TextStyle(
                      color: Colors.grey[500],
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                ),
                // Type de clavier adapté au texte
                keyboardType: TextInputType.text,
                // Capitalise automatiquement la première lettre de chaque phrase
                textCapitalization: TextCapitalization.sentences,
                // Action du bouton du clavier (ici : "Terminé")
                textInputAction: TextInputAction.done,
                // Quand l'utilisateur appuie sur "Terminé" sur le clavier
                onSubmitted: (_) => _enregistreendroit(),
              ),
              const SizedBox(height: 24),
              // Widget pour prendre une photo
              ImagePrise(
                onphotoselectionne: (image) {
                  // Callback : appelé quand une photo est prise
                  // On stocke l'image dans _imageSelectionnee
                  _imageSelectionnee = image;
                },
              ),
              const SizedBox(height: 32),
              
              // Bouton pour enregistrer l'endroit
              ElevatedButton.icon(
                onPressed: _enregistreendroit,
                icon: const Icon(
                  Icons.add,
                  size: 28,
                  color: Colors.white
                ),
                label:  Text(
                  'Ajouter un nouveau endroit',
                  style: GoogleFonts.dmSans(
                    textStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}