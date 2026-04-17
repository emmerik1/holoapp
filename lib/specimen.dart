import 'package:flutter/material.dart';

class Specimen {
  final String name;
  final String category;
  final String image;

  const Specimen({required this.name, required this.category, required this.image});
}

// Bibliothèque d'organes humains réels pour projection 3D
const List<Specimen> kLibrarySpecimens = [
  Specimen(
      name: 'Cœur Humain (Anatomie)',
      category: 'CARDIOLOGIE',
      image: 'https://images.unsplash.com/photo-1530026405186-ed1f139313f8?q=80&w=400'),
  Specimen(
      name: 'Poumons et Système Respiratoire',
      category: 'PNEUMOLOGIE',
      image: 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?q=80&w=400'),
  Specimen(
      name: 'Cerveau (Hémisphères)',
      category: 'NEUROLOGIE',
      image: 'https://images.unsplash.com/photo-1559757175-5700dde675bc?q=80&w=400'),
  Specimen(
      name: 'Structure de l\'Oeil Humain',
      category: 'OPHTALMOLOGIE',
      image: 'https://images.unsplash.com/photo-1576086213369-97a306d36557?q=80&w=400'),
  Specimen(
      name: 'Foie et Vésicule Biliaire',
      category: 'GASTRO-ENTÉROLOGIE',
      image: 'https://images.unsplash.com/photo-1628595351029-c2bf17511435?q=80&w=400'),
  Specimen(
      name: 'Système Rénal (Reins)',
      category: 'NÉPHROLOGIE',
      image: 'https://images.unsplash.com/photo-1530210124550-912dc1381cb8?q=80&w=400'),
  Specimen(
      name: 'Microscopie du Sang',
      category: 'HÉMATOLOGIE',
      image: 'https://images.unsplash.com/photo-1579154235602-3c2ae2099304?q=80&w=400'),
  Specimen(
      name: 'Estomac et Tube Digestif',
      category: 'ANATOMIE',
      image: 'https://images.unsplash.com/photo-1551076805-e1869033e561?q=80&w=400'),
  Specimen(
      name: 'Crâne Humain (Détails)',
      category: 'ANTHROPOLOGIE',
      image: 'https://images.unsplash.com/photo-1550831107-1553da8c8464?q=80&w=400'),
  Specimen(
      name: 'Moelle Osseuse',
      category: 'BIOLOGIE',
      image: 'https://images.unsplash.com/photo-1576086476234-1103be98f096?q=80&w=400'),
];

class SpecimensLibraryWidget extends StatelessWidget {
  final Function(Specimen)? onSelect;

  const SpecimensLibraryWidget({super.key, this.onSelect});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    int crossAxisCount = width > 1200 ? 5 : (width > 800 ? 3 : 2);

    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Bibliothèque de spécimens",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF0F3D43)),
          ),
          const Text(
            "Sélectionnez un organe pour lancer la projection holographique en temps réel.",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.75, // Ajusté pour le nom et le bouton
              ),
              itemCount: kLibrarySpecimens.length,
              itemBuilder: (context, index) {
                final s = kLibrarySpecimens[index];
                return _buildSpecimenCard(context, s);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecimenCard(BuildContext context, Specimen s) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))
        ],
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Container(
              margin: const EdgeInsets.all(10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  s.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.category,
                  style: const TextStyle(fontSize: 9, color: Color(0xFF006677), fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  s.name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F3D43)),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => onSelect?.call(s),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF006677),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text(
                  "Lancer la projection",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}