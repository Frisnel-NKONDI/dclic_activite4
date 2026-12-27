import 'package:material_ui/material_ui.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  final RedacteurController controller;
  final Redacteur redacteur;
  const SupprimerRedacteurPage({
    super.key,
    required this.controller,
    required this.redacteur,
  });

  Future<void> _supprimer(BuildContext context) async {
    await controller.supprimerRedacteur(redacteur.id);
    if (context.mounted) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Suppression réussie'),
          content: Text("Le rédacteur '${redacteur.nom}' a été supprimé."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        title: const Text('Supprimer le Rédacteur'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.warning_amber_rounded,
                  size: 64, color: Colors.redAccent),
              const SizedBox(height: 16),
              Text(
                "Voulez-vous vraiment supprimer le rédacteur '${redacteur.nom}' ?",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                'Spécialité : ${redacteur.specialite}',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => _supprimer(context),
                  icon: const Icon(Icons.delete),
                  label: const Text('Supprimer le rédacteur'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annuler'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}