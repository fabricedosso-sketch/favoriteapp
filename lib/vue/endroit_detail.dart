import 'package:flutter/material.dart';
import 'package:favoriteapp/model/endroit.dart';
import 'package:google_fonts/google_fonts.dart';

/// Page affichant les détails d'un endroit spécifique
class EndroitDetail extends StatelessWidget {
  // Constructeur avec l'endroit à afficher
  const EndroitDetail({
    super.key,
    required this.endroit,
  });

  // L'endroit dont on veut afficher les détails
  final Endroit endroit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'application avec le nom de l'endroit comme titre
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white
        ),
        titleTextStyle: const TextStyle(
          color: Colors.white,
        ),
        backgroundColor: Colors.amber,
        title: Text(
          endroit.nom,
          style: GoogleFonts.dmSans(
            textStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            ),
          ),
        // Le bouton retour est automatiquement ajouté par Flutter à cause du navigator.pop de la page précédente
        ),
        actions: [
          // Ici, on ajoute des actions supplémentaires comme un bouton de suppression(pas encore implémenté)
          IconButton(
            onPressed: () {}, 
            icon: const Icon(
              Icons.delete, 
              )
          ),
        ],
      ),
      // Corps de la page
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Affichage de l'image ou placeholder
              Container(
                width: double.infinity,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: endroit.image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          endroit.image!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      )
                    : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image,
                              size: 80,
                              color: Colors.amber.withOpacity(0.1),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Aucune photo',
                              style: GoogleFonts.dmSans(
                                textStyle: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                )
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
              
              const SizedBox(height: 24),
              
              // Section avec la description de l'endroit
              Text(
                'Description',
                style: GoogleFonts.dmSans(
                  textStyle: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                endroit.description,
                style: GoogleFonts.dmSans(
                  textStyle: TextStyle(
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                    ),
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}