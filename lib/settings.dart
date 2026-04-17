import 'package:flutter/material.dart';
import 'main.dart'; // Import pour accéder au themeNotifier

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // --- ÉTATS LOCAUX ---
  String _langue = 'Français (Standard Scientifique)';
  bool _voiceEnabled = true;

  // Couleur de la charte graphique
  final Color kPrimary = const Color(0xFF006677);

  @override
  Widget build(BuildContext context) {
    // Vérification du mode actuel (Clair ou Sombre)
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // On retire l'appBar et la Sidebar pour un look "intégré" au Dashboard
      backgroundColor: Colors.transparent, // Permet de voir le fond du Dashboard
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- EN-TÊTE DE LA PAGE ---
            Text(
              'Paramètres du système',
              style: TextStyle(
                fontSize: 32, 
                fontWeight: FontWeight.bold, 
                color: kPrimary
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Personnalisez votre laboratoire virtuel et vos préférences linguistiques.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),

            // --- GRILLE OU LISTE DES PARAMÈTRES ---
            // Utilisation d'un ConstrainedBox pour éviter que les cartes ne soient trop larges sur grand écran
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                children: [
                  // SECTION : LANGUE
                  _buildSectionCard(
                    title: 'Langue du système',
                    icon: Icons.language,
                    child: DropdownButtonHideUnderline(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButton<String>(
                          value: _langue,
                          isExpanded: true,
                          onChanged: (val) => setState(() => _langue = val!),
                          items: ['Français (Standard Scientifique)', 'English', 'Español']
                              .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                              .toList(),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // SECTION : COMMANDES VOCALES
                  _buildSectionCard(
                    title: 'Commandes vocales',
                    icon: Icons.mic_external_on,
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Activer la reconnaissance IA'),
                      subtitle: const Text('Permet de manipuler les hologrammes par la voix.'),
                      value: _voiceEnabled,
                      activeColor: kPrimary,
                      onChanged: (val) => setState(() => _voiceEnabled = val),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // SECTION : APPARENCE
                  _buildSectionCard(
                    title: 'Apparence de l\'interface',
                    icon: Icons.palette_outlined,
                    child: Row(
                      children: [
                        _themeButton('Mode Clair', Icons.wb_sunny_outlined, !isDark, () {
                          themeNotifier.value = ThemeMode.light;
                        }),
                        const SizedBox(width: 20),
                        _themeButton('Mode Sombre', Icons.dark_mode_outlined, isDark, () {
                          themeNotifier.value = ThemeMode.dark;
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET : CARTE DE SECTION ---
  Widget _buildSectionCard({required String title, required IconData icon, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04), 
            blurRadius: 20, 
            offset: const Offset(0, 8)
          )
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 22, color: kPrimary),
              const SizedBox(width: 12),
              Text(
                title, 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)
              ),
            ],
          ),
          const SizedBox(height: 25),
          child,
        ],
      ),
    );
  }

  // --- WIDGET : BOUTON DE THÈME ---
  Widget _themeButton(String label, IconData icon, bool selected, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 25),
          decoration: BoxDecoration(
            color: selected ? kPrimary.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: selected ? kPrimary : Colors.grey.withOpacity(0.3), 
              width: 2
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: selected ? kPrimary : Colors.grey, size: 32),
              const SizedBox(height: 10),
              Text(
                label, 
                style: TextStyle(
                  color: selected ? kPrimary : Colors.grey, 
                  fontWeight: FontWeight.bold
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
}