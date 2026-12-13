import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../services/profile_photo_service.dart';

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

  String get _initials {
    final parts = student.name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2);

    final initials = parts.map((part) => part[0]).join().toUpperCase();

    return initials.isEmpty ? '?' : initials;
  }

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

  Widget _buildPhoto() {
    final photo = student.photo;

    if (photo == null || photo.isEmpty) {
      return _buildInitials();
    }

    if (photo.startsWith(ProfilePhotoService.prefix)) {
      final bytes = ProfilePhotoService.decodePhoto(photo);

      if (bytes == null || bytes.isEmpty) {
        return _buildInitials();
      }

      return Image.memory(
        bytes,
        width: size,
        height: size,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (context, error, stackTrace) {
          return _buildInitials();
        },
      );
    }

    return Image.asset(
      photo,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _buildInitials();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
        child: ClipOval(child: _buildPhoto()),
      ),
    );
  }
}
