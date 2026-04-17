import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dashboard.dart'; // Nécessaire pour accéder à DashboardPageState

const Color kPrimary = Color(0xFF006677);
const Color kBgGray = Color(0xFFF1F5F9);
const Color kTextLight = Color(0xFF64748B);
const Color kDarkTeal = Color(0xFF0F3D43);

class CreateLessonPage extends StatefulWidget {
  const CreateLessonPage({super.key});

  @override
  State<CreateLessonPage> createState() => _CreateLessonPageState();
}

class _CreateLessonPageState extends State<CreateLessonPage> {
  String _selectedSpecimenName = "Aucun spécimen sélectionné";

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kBgGray.withOpacity(0.4),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Créer une nouvelle leçon",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: kDarkTeal),
                  ),
                  const Text(
                    "Rédigez votre parcours pédagogique et sélectionnez vos ressources 3D.",
                    style: TextStyle(color: kTextLight, fontSize: 16),
                  ),
                  const SizedBox(height: 30),
                  
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- Colonne GAUCHE : Formulaire ---
                      Expanded(
                        flex: 3, 
                        child: FormColumn(
                          selectedSpecimen: _selectedSpecimenName,
                          onUploadTap: () {
                            setState(() {
                              _selectedSpecimenName = "Fichier_Local_Importé.obj";
                            });
                          },
                        )
                      ),
                      const SizedBox(width: 40),
                      
                      // --- Colonne DROITE : Bouton + (Redirection) ---
                      Expanded(
                        flex: 2, 
                        child: LibraryAccessPanel(
                          onAddTap: () {
                            // CETTE LIGNE FAIT LA REDIRECTION VERS LA BIBLIOTHÈQUE
                            final dashboardState = context.findAncestorStateOfType<DashboardPageState>();
                            if (dashboardState != null) {
                              dashboardState.setState(() {
                                dashboardState.selectedIndex = 2; // Index de la page bibliothèque
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  const ActionButtons(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FormColumn extends StatelessWidget {
  final String selectedSpecimen;
  final VoidCallback onUploadTap;
  
  const FormColumn({super.key, required this.selectedSpecimen, required this.onUploadTap});

  @override
  Widget build(BuildContext context) {
    bool isDefault = selectedSpecimen == "Aucun spécimen sélectionné";

    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC), 
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel("TITRE DE LA LEÇON"),
          const SizedBox(height: 10),
          _customTextField("Ex: Étude de la structure osseuse du fémur"),
          const SizedBox(height: 30),
          _buildLabel("SPÉCIMEN SÉLECTIONNÉ OU IMPORTÉ"),
          const SizedBox(height: 10),
          InkWell(
            onTap: onUploadTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDefault ? kPrimary.withOpacity(0.2) : Colors.green),
              ),
              child: Row(
                children: [
                  Icon(isDefault ? Icons.cloud_upload_outlined : Icons.check_circle, color: isDefault ? kPrimary : Colors.green),
                  const SizedBox(width: 15),
                  Expanded(child: Text(selectedSpecimen, style: const TextStyle(fontWeight: FontWeight.bold, color: kDarkTeal))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          _buildLabel("NOTES PÉDAGOGIQUES"),
          const SizedBox(height: 10),
          _customTextField("Points clés à souligner durant la projection...", maxLines: 5),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) => Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: kPrimary, letterSpacing: 1.1));
  Widget _customTextField(String h, {int maxLines = 1}) => TextField(maxLines: maxLines, decoration: InputDecoration(hintText: h, fillColor: Colors.white, filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: const EdgeInsets.all(20)));
}

class LibraryAccessPanel extends StatelessWidget {
  final VoidCallback onAddTap;
  const LibraryAccessPanel({super.key, required this.onAddTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("BIBLIOTHÈQUE SCIENTIFIQUE", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: kPrimary)),
        const SizedBox(height: 15),
        Container(
          width: double.infinity,
          height: 500,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.black.withOpacity(0.05))),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.library_books_outlined, size: 60, color: kTextLight),
              const SizedBox(height: 20),
              const Text("Ajouter un spécimen", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 40),
              IconButton(
                icon: const Icon(Icons.add_circle, size: 70, color: kPrimary),
                onPressed: onAddTap, // APPELLE LA REDIRECTION
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: () {
             final ds = context.findAncestorStateOfType<DashboardPageState>();
             if (ds != null) ds.setState(() => ds.selectedIndex = 3);
          },
          icon: const Icon(Icons.auto_awesome, color: Colors.white),
          label: const Text("LANCER LA PROJECTION"),
          style: ElevatedButton.styleFrom(backgroundColor: kPrimary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 25), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        ),
      ],
    );
  }
}