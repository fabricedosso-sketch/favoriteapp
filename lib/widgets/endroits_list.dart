import 'package:favoriteapp/model/endroit.dart';
import 'package:flutter/material.dart';
import 'package:favoriteapp/vue/endroit_detail.dart';
import 'package:google_fonts/google_fonts.dart';


/// Widget qui affiche la liste des endroits favoris
class EndroitsList extends StatelessWidget {
  // Constructeur avec une clé optionnelle et une liste d'endroits requise
  const EndroitsList({
    super.key,
    required this.endroits,
  });

  // Liste des endroits à afficher
  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    // Si la liste est vide, afficher un message centré
    if (endroits.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icône de localisation
            Icon(
              Icons.location_on,
              size: 80,
              color: Colors.amber,
            ),
            const SizedBox(height: 16),
            // Message indiquant qu'il n'y a pas d'endroits
            Text(
              'Pas d\'endroits favoris pour le moment',
              style: GoogleFonts.dmSans(
                textStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                )
              )
            ),
            const SizedBox(height: 4),
            Text(
              'Commencez par en ajouter un !',
              style: GoogleFonts.dmSans(
                textStyle: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Si la liste n'est pas vide, afficher la liste avec ListView.builder
    return ListView.builder(
      // Nombre d'éléments dans la liste
      itemCount: endroits.length,
      
      // Fonction appelée pour construire chaque élément de la liste
      // itemBuilder est appelé pour chaque index de 0 à itemCount-1
      itemBuilder: (context, index) {
        // Récupérer l'endroit à l'index actuel
        final endroit = endroits[index];
        
        // Créer un ListTile (élément de liste cliquable)
        return ListTile(
          // Icône/Image à gauche
          leading: endroit.image != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.file(
                    endroit.image!,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                )
              : const CircleAvatar(
                  child: Icon(
                    Icons.place),
                ),
          
          // Titre : nom de l'endroit
          title: Text(
            endroit.nom,
            style: GoogleFonts.dmSans(
              textStyle: TextStyle(
                  fontWeight: FontWeight.bold,
              ),
            ),
          ),
          subtitle: Text(
            endroit.description,
            style: GoogleFonts.dmSans(
              textStyle: TextStyle(
                  color: Colors.black.withOpacity(0.7),
              ),
            ),
          ),

          // Icône de flèche à droite pour indiquer qu'on peut cliquer
          trailing: const Icon(
            Icons.arrow_forward_ios, 
            size: 16),
          
          // Action à effectuer quand on tape sur l'élément
          onTap: () {
            // Navigation vers la page de détails
            Navigator.of(context).push(
              MaterialPageRoute(
                // Créer la page de détails en lui passant l'endroit sélectionné
                builder: (context) => EndroitDetail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}