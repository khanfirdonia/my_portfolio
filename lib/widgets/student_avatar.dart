import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentAvatar extends StatelessWidget {
  final Student student;
  final Color color;
  final double size;

  const StudentAvatar({
    super.key,
    required this.student,
    required this.color,
    this.size = 120,
  });

  // "Nour Omrane" -> "NO"
  String get _initials {
    final parts = student.name.trim().split(' ');
    return parts
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0])
        .join()
        .toUpperCase();
  }

  // Les initiales sur fond dégradé (si pas de photo)
  Widget _buildInitials() {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(color, Colors.white, 0.3)!, color],
        ),
      ),
      child: Text(
        _initials,
        style: TextStyle(
          fontSize: size * 0.32,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? photo = student.photo;

    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(size * 0.05),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Color.lerp(color, Colors.white, 0.65),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: photo == null
            ? _buildInitials()
            : ClipOval(
                child: Image.asset(
                  photo,
                  fit: BoxFit.cover,
                  width: size,
                  height: size,
                  errorBuilder: (context, error, stackTrace) => _buildInitials(),
                ),
              ),
      ),
    );
  }
}