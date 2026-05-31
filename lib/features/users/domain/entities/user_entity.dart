class UserEntity {
  const UserEntity({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.city,
    required this.street,
    required this.companyName,
    required this.avatarUrl,
  });

  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String city;
  final String street;
  final String companyName;
  final String avatarUrl;
}