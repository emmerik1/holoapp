import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'lesson.dart';
import 'projection.dart';
import 'specimen.dart';
import 'settings.dart'; // AJOUT : Import indispensable pour SettingsPage

const Color kPrimary = Color(0xFF006677);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => DashboardPageState();
}

class DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  // L'ordre des pages doit correspondre strictement aux index de la Sidebar
  final List<Widget> _pages = [
    const DashboardHomeContent(),    // Index 0
    const CreateLessonPage(),        // Index 1
    const SpecimensLibraryWidget(),  // Index 2 (Assurez-vous que onSelect n'est plus 'required' dans specimen.dart)
    const ProjectionPage(),          // Index 3
    const SettingsPage(),            // Index 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          SizedBox(
            width: 260,
            child: SidebarNavigation(
              selectedIndex: selectedIndex,
              onItemSelected: (index) => setState(() => selectedIndex = index),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                const TopHeader(),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    // Utilisation de IndexedStack pour préserver l'état des pages si nécessaire
                    child: _pages[selectedIndex], 
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DashboardHomeContent extends StatelessWidget {
  const DashboardHomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WelcomeSection(),
          const SizedBox(height: 25),
          Center(
            child: Container(
              width: 500,
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: kPrimary.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                children: [
                  const Icon(Icons.add_circle_outline, size: 70, color: kPrimary),
                  const SizedBox(height: 20),
                  const Text(
                    "Commencer une leçon",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),
                  const SizedBox(height: 25),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      children: const [
                        _InfoRow(icon: Icons.visibility_outlined, label: "Enseignement Visuel"),
                        SizedBox(height: 12),
                        _InfoRow(icon: Icons.explore_outlined, label: "Contenu Exploratif"),
                        SizedBox(height: 12),
                        _InfoRow(icon: Icons.videocam_outlined, label: "Projection en temps réel"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      final dashboardState = context.findAncestorStateOfType<DashboardPageState>();
                      if (dashboardState != null) {
                        dashboardState.setState(() {
                          dashboardState.selectedIndex = 1; 
                        });
                      }
                    },
                    child: const Text("Créer maintenant", style: TextStyle(fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoRow({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: kPrimary, size: 20),
        const SizedBox(width: 15),
        Text(label, style: TextStyle(color: Colors.grey.shade700, fontSize: 15, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class SidebarNavigation extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;
  const SidebarNavigation({super.key, required this.selectedIndex, required this.onItemSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kPrimary,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("HoloApp", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 50),
          _navItem(0, Icons.grid_view_rounded, "Tableau de bord"),
          _navItem(1, Icons.book, "Leçons"),
          _navItem(2, Icons.biotech, "Spécimens"),
          _navItem(3, Icons.videocam, "Projection"), // Index 3
          _navItem(4, Icons.settings, "Paramètres"), // Index 4
          
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white70),
            title: const Text("Déconnexion", style: TextStyle(color: Colors.white)),
            onTap: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    bool active = selectedIndex == index;
    return ListTile(
      onTap: () => onItemSelected(index),
      leading: Icon(icon, color: active ? Colors.white : Colors.white54),
      title: Text(label, style: TextStyle(color: active ? Colors.white : Colors.white70)),
      tileColor: active ? Colors.white.withOpacity(0.15) : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}

class TopHeader extends StatelessWidget {
  const TopHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        children: [
          const Text("Mon Espace", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Spacer(),
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 20),
          CircleAvatar(backgroundColor: kPrimary.withOpacity(0.1), child: const Icon(Icons.person, color: kPrimary)),
        ],
      ),
    );
  }
}

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Bienvenue, Enseignant 👋", 
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
        Text("Prêt à explorer les merveilles de la nature ?", 
          style: TextStyle(color: Colors.grey, fontSize: 16)),
      ],
    );
  }
}