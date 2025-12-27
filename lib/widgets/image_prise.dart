import 'dart:io';
import 'package:flutter/material.dart';
// Le package utilisé pour accéder à la caméra et à la galerie
import 'package:image_picker/image_picker.dart';

import 'package:google_fonts/google_fonts.dart';

/* Widget permettant de prendre une photo avec la caméra
 Ce widget :
   - Affiche un bouton "Prendre photo" si aucune photo n'est prise
   - Affiche l'aperçu de la photo une fois prise
   - Permet de reprendre une photo en cliquant sur l'aperçu
*/
class ImagePrise extends StatefulWidget {
  // Constructeur avec callback obligatoire
  const ImagePrise({
    super.key,
    required this.onphotoselectionne,
  });

  /* Fonction de rappel (callback) appelée quand une photo est prise
    Cette fonction reçoit l'image capturée sous forme de File
    Elle est appelée par le parent (AjoutEndroit) pour stocker l'image 
  */
  final void Function(File image) onphotoselectionne;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  /* Stocke l'image sélectionnée/capturée
     File? signifie que cette variable peut être :
     - null : aucune photo prise
     - File : une photo a été prise
  */
  File? _photoselectionne;

  // Méthode pour ouvrir la caméra et choisir une photo dans la gallerie
  Future<void> _prendrePhoto() async {
    // Créer une instance d'ImagePicker
    final imagePicker = ImagePicker();

    // Afficher un menu de sélection en bas de l'écran
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(
              Icons.camera_alt,
              color: Colors.black,
              ),
            title: Text(
              'Prendre une photo',
              style: GoogleFonts.dmSans(
                textStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            onTap: () => Navigator.of(ctx).pop(
              ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(
              Icons.photo_library,
              color: Colors.black,
              ),
            title:  Text(
              'Choisir dans la galerie',
              style: GoogleFonts.dmSans(
                textStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            onTap: () => Navigator.of(ctx).pop(
              ImageSource.gallery),
          ),
        ],
      ),
    );
    // Si l'utilisateur n'a rien choisi (clic à côté), on arrête
    if (source == null) {
      return; 
    }

    /* maxWidth: 600 : redimensionne l'image pour économiser de l'espace
     imageQuality: 85 : compression (0-100, 100 = qualité max) */
    final photoprise = await imagePicker.pickImage(
      source: source,
      maxWidth: 600,
      imageQuality: 85,
    );

    // Si l'utilisateur annule, photoprise sera null
    if (photoprise == null) {
      return; // Sortir de la fonction sans rien faire
    }

    /* Convertir XFile (retourné par image_picker) en File
     XFile est un wrapper multiplateforme, File est plus simple à utiliser */
    final imageFile = File(photoprise.path);

    // Mettre à jour l'état pour afficher l'aperçu
    setState(() {
      _photoselectionne = imageFile;
    });

    /* Appeler le callback pour informer le parent (AjoutEndroit)
     Le ! signifie "je suis sûr que _photoselectionne n'est pas null" */
    widget.onphotoselectionne(_photoselectionne!);
  }

  @override
  Widget build(BuildContext context) {
    // Variable pour stocker le contenu à afficher
    Widget contenu;

    // Si aucune photo n'a été prise
    if (_photoselectionne == null) {
      // Afficher un bouton pour prendre une photo
      contenu = TextButton.icon(
        onPressed: _prendrePhoto,
        icon: const Icon(
          Icons.camera, 
          size: 32,
          color: Colors.amber,
          ),
        label: const Text(
          'Prendre photo',
          style: TextStyle(
            fontSize: 16,
            color: Colors.amber
            ),
        ),
        style: TextButton.styleFrom(
          foregroundColor: Colors.amber,
        ),
      );
    } else {
      /* Si une photo a été prise, afficher l'aperçu
       GestureDetector permet de détecter les tap (clics) */
      contenu = GestureDetector(
        onTap: _prendrePhoto, // Reprendre une photo si on clique sur l'aperçu
        child: Stack(
          children: [
            // Afficher l'image avec Image.file
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                _photoselectionne!,
                fit: BoxFit.cover, // Remplit tout l'espace
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            // Badge "Cliquer pour reprendre" en haut à droite
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 16,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Reprendre',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Container principal avec bordure
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey,
          width: 1,
        ),
      ),
      // Center pour centrer le contenu (bouton ou image)
      child: Center(
        child: contenu),
    );
  }
}