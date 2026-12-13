import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:image_picker/image_picker.dart';

class ProfilePhotoException implements Exception {
  final String message;

  const ProfilePhotoException(this.message);

  @override
  String toString() => message;
}

class ProfilePhotoService {
  static const String prefix = 'base64:';
  static const int maxBytes = 256 * 1024;

  final ImagePicker _picker = ImagePicker();

  Future<String?> pickPhoto() async {
    try {
      final image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 75,
        requestFullMetadata: false,
      );

      if (image == null) {
        return null;
      }

      final bytes = await image.readAsBytes();

      if (bytes.isEmpty) {
        throw const ProfilePhotoException(
          'Cette image est vide. Choisis une autre photo.',
        );
      }

      if (bytes.length > maxBytes) {
        throw const ProfilePhotoException(
          'Photo trop volumineuse. Choisis une image plus légère '
          '(256 Ko maximum).',
        );
      }

      try {
        final codec = await ui.instantiateImageCodec(bytes);
        codec.dispose();
      } catch (_) {
        throw const ProfilePhotoException(
          'Cette image ne peut pas être lue. '
          'Essaie une photo JPG ou PNG.',
        );
      }

      return '$prefix${base64Encode(bytes)}';
    } on ProfilePhotoException {
      rethrow;
    } catch (_) {
      throw const ProfilePhotoException(
        'Impossible d’accéder à la photo. Réessaie.',
      );
    }
  }

  static Uint8List? decodePhoto(String? photo) {
    if (photo == null || !photo.startsWith(prefix)) {
      return null;
    }

    try {
      return base64Decode(photo.substring(prefix.length));
    } on FormatException {
      return null;
    }
  }
}
