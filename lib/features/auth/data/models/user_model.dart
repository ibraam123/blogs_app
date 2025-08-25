import '../../../../core/entities/user_entity.dart';



class UserModel extends User {
  UserModel({required super.id, required super.email, required super.name});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Debug print to see what data we're working with
    print('UserModel.fromJson received keys: ${json.keys}');

    // Extract name safely with multiple fallbacks
    String userName = '';

    // Method 1: Check raw_user_meta_data
    if (json['raw_user_meta_data'] != null &&
        json['raw_user_meta_data'] is Map<String, dynamic>) {
      final rawMeta = json['raw_user_meta_data'] as Map<String, dynamic>;
      userName = rawMeta['name'] ?? '';
      print('Name from raw_user_meta_data: $userName');
    }

    // Method 2: Check user_metadata (alternative location)
    if (userName.isEmpty &&
        json['user_metadata'] != null &&
        json['user_metadata'] is Map<String, dynamic>) {
      final userMeta = json['user_metadata'] as Map<String, dynamic>;
      userName = userMeta['name'] ?? '';
      print('Name from user_metadata: $userName');
    }

    // Method 3: Direct name field
    if (userName.isEmpty) {
      userName = json['name'] ?? '';
      print('Name from direct field: $userName');
    }

    // Method 4: Email as fallback name
    if (userName.isEmpty) {
      userName = json['email']?.split('@').first ?? 'User';
      print('Name from email fallback: $userName');
    }

    return UserModel(
      id: json['id']?.toString() ?? "",
      email: json['email']?.toString() ?? "",
      name: userName,
    );
  }
}