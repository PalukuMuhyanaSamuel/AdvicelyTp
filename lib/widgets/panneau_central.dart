import 'package:advicely/data/model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//Telechargement de la bibliotheque flutter "translator:'^1.0.4+1'" de traduction pour cause de manque d'API gratuit
import 'package:translator/translator.dart';

class PanneauCentral extends StatelessWidget {
  final Future conseilTraduit;
  String texte = "";

  // Translator
  final traducteur = GoogleTranslator();

  PanneauCentral({super.key, required this.conseilTraduit});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Color(0xFF5A7D75),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25),
          bottomLeft: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(100),
            offset: Offset(0, 4),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
      child: FutureBuilder(
        future: conseilTraduit,
        builder: (context, asyncSnapshot) {
          texte = "";

          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: SizedBox(
                height: 40,
                width: 40,
                child: CircularProgressIndicator(backgroundColor: Colors.white),
              ),
            );
          } else if (asyncSnapshot.hasData) {
            final conseil = asyncSnapshot.data as Conseil;

            // FutureBuilder pour la traduction
            return FutureBuilder(
              future: traducteur.translate(
                conseil.conseilTexte,
                from: 'en',
                to: 'fr',
              ),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: SizedBox(
                      height: 40,
                      width: 40,
                      child: CircularProgressIndicator(
                        backgroundColor: Colors.white,
                      ),
                    ),
                  );
                } else if (snap.hasData) {
                  texte = snap.data!.text;

                  return Center(
                    child: Text(
                      texte,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.enriqueta(
                        color: Colors.white,
                        fontSize: 32,
                      ),
                    ),
                  );
                } else {
                  return Center(
                    child: Text(
                      "Erreur de traduction",
                      style: GoogleFonts.inter(
                        color: Color.fromARGB(255, 240, 186, 182),
                        fontSize: 24,
                      ),
                    ),
                  );
                }
              },
            );
          } else if (asyncSnapshot.hasError) {
            return Center(
              child: Text(
                "[Erreur]: une erreur s'est produite lors du chargement",
                style: GoogleFonts.inter(
                  color: const Color.fromARGB(255, 240, 186, 182),
                  fontSize: 24,
                ),
              ),
            );
          } else {
            return Center(
              child: SizedBox(
                height: 40,
                width: 40,
                child: CircularProgressIndicator(backgroundColor: Colors.white),
              ),
            );
          }
        },
      ),
    );
  }
}
