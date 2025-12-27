import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:favoriteapp/providers/endroits_utilisateurs.dart';
import 'package:favoriteapp/widgets/endroits_list.dart';
import 'package:favoriteapp/vue/ajout_endroit.dart';
import 'package:google_fonts/google_fonts.dart';


/// Écran principal affichant la liste des endroits favoris
class EndroitsInterface extends ConsumerWidget {
  const EndroitsInterface({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch : écoute les changements du provider
    // Chaque fois que la liste d'endroits change, ce widget se reconstruit
    final endroitsutilisateur = ref.watch(endroitsprovider);

    return Scaffold(
      backgroundColor: Colors.white,
      // Barre d'application
      appBar: AppBar(
        title:  Text(
          'Mes endroits préférés',
          style: GoogleFonts.dmSans(
            textStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            ),
          ),
        ),
        // Couleur de fond de l'AppBar
        backgroundColor: Colors.amber,
        // Couleur du texte et des icônes
        foregroundColor: Colors.white,
        
        // Actions : boutons dans la barre d'application
        actions: [
          // Bouton pour ajouter un nouvel endroit
          IconButton(
            icon: const Icon(
              Icons.add),
            tooltip: 'Ajouter un endroit', // Texte affiché au survol (long press)
            onPressed: () {
              // Navigation vers la page d'ajout
              // Navigator.push retourne une Future
              // On peut attendre son résultat avec .then() ou await
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const AjoutEndroit(),
                ),
              );
            },
          ),
        ],
      ),
      
      // Corps de la page : liste des endroits avec un padding
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        // Passe la liste d'endroits au widget EndroitsList
        child: EndroitsList(
          endroits: endroitsutilisateur),
      ),
    );
  }
}