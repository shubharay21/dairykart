/// Immutable user profile model for demo authentication.
class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.pincode,
  });

  final String name;
  final String email;
  final String phone;
  final String address;
  final String pincode;

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? address,
    String? pincode,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      pincode: pincode ?? this.pincode,
    );
  }
}
