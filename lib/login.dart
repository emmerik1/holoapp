import 'package:flutter/material.dart';
import 'dart:ui';

const Color kPrimary = Color(0xFF006677);

// ═════════════════════════════════════════════════════════════
//  PAGE DE CONNEXION (LOGIN)
// ═════════════════════════════════════════════════════════════
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _passVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(builder: (context, constraints) {
        if (constraints.maxWidth > 1000) {
          return Row(children: [
            Expanded(child: _buildLeftPanel()),
            Expanded(child: _buildForm()),
          ]);
        }
        return _buildForm();
      }),
    );
  }

  // --- PANNEAU GAUCHE : PILIERS ALIGNÉS ---
  Widget _buildLeftPanel() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [kPrimary, kPrimary.withOpacity(0.85)],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _LogoWithHalo(iconSize: 85, color: Colors.white),
              const SizedBox(height: 30),
              const Text(
                'Enseignement Visuel',
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 15),
              const Text(
                'La plateforme de projection holographique 3D\ndédiée à l\'éducation scientifique.',
                style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 45),
              
              // --- CADRE DES PILIERS (RÉALISTE ET ALIGNÉ) ---
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    width: 320,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: Column(
                      children: const [
                        _FeatureRow(icon: Icons.visibility_outlined, label: "Enseignement Visuel"),
                        SizedBox(height: 15),
                        _FeatureRow(icon: Icons.explore_outlined, label: "Contenu Exploratif"),
                        SizedBox(height: 15),
                        _FeatureRow(icon: Icons.videocam_outlined, label: "Projection en temps réel"),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(40),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Form(
            key: _formKey,
            child: Column(children: [
              _LogoWithHalo(iconSize: 60, color: kPrimary),
              const SizedBox(height: 40),
              const Text('Bon retour !', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              const SizedBox(height: 10),
              const Text('Connectez-vous pour accéder à vos leçons.', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 35),
              _inputField('Email', Icons.email_outlined),
              const SizedBox(height: 20),
              _inputField(
                'Mot de passe', 
                Icons.lock_outline, 
                obscure: !_passVisible,
                suffix: IconButton(
                  icon: Icon(_passVisible ? Icons.visibility : Icons.visibility_off),
                  onPressed: () => setState(() => _passVisible = !_passVisible),
                ),
              ),
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary, 
                    foregroundColor: Colors.white, 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 2,
                  ),
                  onPressed: () => Navigator.pushReplacementNamed(context, '/dashboard'),
                  child: const Text('Se connecter', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 25),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupPage())),
                child: const Text('Pas encore de compte ? Créer un compte', style: TextStyle(color: kPrimary, fontWeight: FontWeight.bold)),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _inputField(String label, IconData icon, {bool obscure = false, Widget? suffix}) {
    return TextFormField(
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: kPrimary),
        suffixIcon: suffix,
        filled: true,
        fillColor: const Color(0xFFFAFBFC),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.shade300)),
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════
//  PAGE D'INSCRIPTION AMÉLIORÉE
// ═════════════════════════════════════════════════════════════
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool _passVisible = false;
  bool _confirmVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, backgroundColor: Colors.white, foregroundColor: kPrimary),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(40),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(children: [
              _LogoWithHalo(iconSize: 60, color: kPrimary),
              const SizedBox(height: 30),
              const Text('Créer un compte', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 35),
              _signupInput('Nom complet', Icons.person_outline),
              const SizedBox(height: 18),
              _signupInput('Email', Icons.email_outlined),
              const SizedBox(height: 18),
              _signupInput(
                'Mot de passe', 
                Icons.lock_outline, 
                obscure: !_passVisible,
                suffix: IconButton(
                  icon: Icon(_passVisible ? Icons.visibility : Icons.visibility_off),
                  onPressed: () => setState(() => _passVisible = !_passVisible),
                ),
              ),
              const SizedBox(height: 18),
              _signupInput(
                'Confirmer le mot de passe', 
                Icons.lock_reset, 
                obscure: !_confirmVisible,
                suffix: IconButton(
                  icon: Icon(_confirmVisible ? Icons.visibility : Icons.visibility_off),
                  onPressed: () => setState(() => _confirmVisible = !_confirmVisible),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary, 
                    foregroundColor: Colors.white, 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                  ),
                  onPressed: () => Navigator.pushReplacementNamed(context, '/dashboard'),
                  child: const Text('S\'inscrire', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _signupInput(String label, IconData icon, {bool obscure = false, Widget? suffix}) {
    return TextFormField(
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: kPrimary),
        suffixIcon: suffix,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════
//  WIDGETS DE DESIGN (LOGO & LIGNES)
// ═════════════════════════════════════════════════════════════
class _LogoWithHalo extends StatelessWidget {
  final double iconSize;
  final Color color;
  const _LogoWithHalo({required this.iconSize, required this.color});
  @override
  Widget build(BuildContext context) {
    return Stack(alignment: Alignment.center, children: [
      Opacity(opacity: 0.2, child: ImageFiltered(imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5), child: Icon(Icons.school_rounded, size: iconSize * 1.3, color: color))),
      Icon(Icons.school_rounded, size: iconSize, color: color),
    ]);
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureRow({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(width: 15),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
