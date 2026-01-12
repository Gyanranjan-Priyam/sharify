import 'dart:typed_data';

/// Model class representing a file to be transferred
class TransferFile {
  final String id;
  final String name;
  final String path;
  final int size;
  final String mimeType;
  final Uint8List? bytes; // For web platform

  TransferFile({
    required this.id,
    required this.name,
    required this.path,
    required this.size,
    required this.mimeType,
    this.bytes,
  });

  factory TransferFile.fromJson(Map<String, dynamic> json) {
    return TransferFile(
      id: json['id'] as String,
      name: json['name'] as String,
      path: json['path'] as String,
      size: json['size'] as int,
      mimeType: json['mimeType'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'path': path,
      'size': size,
      'mimeType': mimeType,
    };
  }

  TransferFile copyWith({
    String? id,
    String? name,
    String? path,
    int? size,
    String? mimeType,
  }) {
    return TransferFile(
      id: id ?? this.id,
      name: name ?? this.name,
      path: path ?? this.path,
      size: size ?? this.size,
      mimeType: mimeType ?? this.mimeType,
    );
  }

  @override
  String toString() {
    return 'TransferFile(id: $id, name: $name, size: $size)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TransferFile && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
