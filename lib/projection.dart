import 'dart:math';
import 'dart:async'; // Nécessaire pour le chrono
import 'package:flutter/material.dart';

const Color kPrimaryProj = Color(0xFF006677);
const Color kDarkBgProj  = Color(0xFF0F262D);

class ProjectionPage extends StatefulWidget {
  const ProjectionPage({super.key});

  @override
  State<ProjectionPage> createState() => _ProjectionPageState();
}

class _ProjectionPageState extends State<ProjectionPage> with TickerProviderStateMixin {
  late final AnimationController _rotCtrl;
  late final AnimationController _floatCtrl;
  
  bool _isPlaying = true;
  
  // Gestion du temps
  Timer? _timer;
  int _currentSeconds = 45; // Temps de départ
  // CORRECTION : static const est obligatoire pour une constante de classe
  static const int _totalSeconds = 150; // 02:30 total

  @override
  void initState() {
    super.initState();
    _rotCtrl = AnimationController(duration: const Duration(seconds: 8), vsync: this)..repeat();
    _floatCtrl = AnimationController(duration: const Duration(seconds: 3), vsync: this)..repeat(reverse: true);
    
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // Le temps n'avance que si la lecture est active
      if (_isPlaying && _currentSeconds < _totalSeconds) {
        setState(() {
          _currentSeconds++;
        });
      }
    });
  }

  @override
  void dispose() {
    _rotCtrl.dispose();
    _floatCtrl.dispose();
    _timer?.cancel();
    super.dispose();
  }

  // Fonction pour formater les secondes (ex: 75 -> 01:15)
  String _formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return "${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _rotCtrl.repeat();
        _floatCtrl.repeat(reverse: true);
      } else {
        // CORRECTION : Arrête immédiatement la rotation ET le flottement
        _rotCtrl.stop();
        _floatCtrl.stop(); 
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF1F5F9),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        color: kDarkBgProj,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(child: CustomPaint(painter: _GridPainter())),
                          _buildStatusBadge(),
                          _buildAnimatedSpecimen(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 25),
                  SizedBox(width: 280, child: _buildSidePanel()),
                ],
              ),
            ),
          ),
          _buildBottomControlBar(),
        ],
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Positioned(
      top: 20, right: 20,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: (_isPlaying ? Colors.red : Colors.orange).withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: (_isPlaying ? Colors.red : Colors.orange).withOpacity(0.4)),
        ),
        child: Text(
          _isPlaying ? 'PROJECTION EN DIRECT' : 'PROJECTION EN PAUSE', 
          style: TextStyle(
            color: _isPlaying ? Colors.red : Colors.orange, 
            fontSize: 10, 
            fontWeight: FontWeight.bold
          )
        ),
      ),
    );
  }

  Widget _buildAnimatedSpecimen() {
    return Center(
      child: AnimatedBuilder(
        animation: Listenable.merge([_rotCtrl, _floatCtrl]),
        builder: (context, child) {
          final floatOffset = Tween<double>(begin: -15, end: 15).evaluate(_floatCtrl);
          
          return Transform.translate(
            offset: Offset(0, floatOffset),
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(_rotCtrl.value * 2 * pi),
              child: Container(
                width: 250, height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: (_isPlaying ? kPrimaryProj : Colors.grey).withOpacity(0.4), 
                      blurRadius: 60
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(125),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1530026405186-ed1f139313f8?w=500', 
                    fit: BoxFit.cover
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSidePanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Statut Système', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        _statusTile('Projecteur', 'Connecté', Colors.green),
        _statusTile('Mouvement', _isPlaying ? 'Actif' : 'En pause', _isPlaying ? Colors.green : Colors.orange),
        _statusTile('Chaleur', 'Stable (34°C)', Colors.green),
        const Spacer(),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
          onPressed: () => Navigator.pop(context),
          child: const Center(child: Text("ARRÊTER LA SESSION")),
        )
      ],
    );
  }

  Widget _statusTile(String label, String val, Color col) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label), Text(val, style: TextStyle(color: col, fontWeight: FontWeight.bold))],
      ),
    );
  }

  Widget _buildBottomControlBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      color: Colors.white,
      child: Row(
        children: [
          IconButton(
            onPressed: _togglePlay, 
            icon: Icon(
              _isPlaying ? Icons.pause_circle : Icons.play_circle, 
              color: kPrimaryProj, 
              size: 40
            )
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Slider(
              value: _currentSeconds.toDouble(), 
              min: 0,
              max: _totalSeconds.toDouble(),
              activeColor: kPrimaryProj,
              onChanged: (val) {
                setState(() {
                  _currentSeconds = val.toInt();
                });
              }
            )
          ),
          const SizedBox(width: 15),
          // Affichage dynamique et formaté du temps
          Text("${_formatTime(_currentSeconds)} / ${_formatTime(_totalSeconds)}", 
            style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'monospace')),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.cyan.withOpacity(0.1)..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 40) { canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint); }
    for (double y = 0; y < size.height; y += 40) { canvas.drawLine(Offset(0, y), Offset(size.width, y), paint); }
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}