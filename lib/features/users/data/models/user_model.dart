import 'package:final_5th_month/features/users/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.username,
    required super.email,
    required super.phone,
    required super.website,
    required super.city,
    required super.street,
    required super.companyName,
    required super.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final address = json['address'] as Map<String, dynamic>;
    final company = json['company'] as Map<String, dynamic>;

    final avatars = {
      1: 'https://img.magnific.com/free-photo/portrait-handsome-young-man-closeup_176420-15568.jpg?semt=ais_hybrid&w=740&q=80',
      2: 'https://img.magnific.com/free-photo/business-man-by-skyscraper_1303-13655.jpg?semt=ais_hybrid&w=740&q=80',
      3: 'https://img.magnific.com/free-photo/horizontal-portrait-smiling-happy-young-pleasant-looking-female-wears-denim-shirt-stylish-glasses-with-straight-blonde-hair-expresses-positiveness-poses_176420-13176.jpg?semt=ais_hybrid&w=740&q=80',
      4: 'https://img.magnific.com/free-photo/handsome-unshaven-european-man-has-serious-self-confident-expression-wears-glasses_273609-17344.jpg?semt=ais_hybrid&w=740&q=80',
      5: 'https://img.magnific.com/free-photo/attractive-european-girl-with-charming-smile-keeps-arms-folded-wears-round-spectacles_273609-18493.jpg?semt=ais_hybrid&w=740&q=80',
      6: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpcnECaSbgwKILd0CVLTJMsQtSqCJXavqyHA&s',
      7: 'https://img.magnific.com/free-photo/close-up-young-person-barbeque_23-2149271979.jpg?semt=ais_hybrid&w=740&q=80',
      8: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTH3AmxSPlmLSpaarcaqZ_FsYnFbkc3Q5y7Ag&s',
      9: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD8Q-haBPIxc7cCppiUSdZlbHO1_4MbW7dyQ&s',
      10: 'https://img.magnific.com/free-photo/portrait-blond-smiling-woman-holding-hands-clenched-together-ready-help-looking-friendly-cute-your-service-standing-white-wall_176420-39394.jpg?semt=ais_hybrid&w=740&q=80',
    };

    return UserModel(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
      phone: json['phone'],
      website: json['website'],
      city: address['city'],
      street: address['street'],
      companyName: company['name'],
      avatarUrl: avatars[json['id']]!,
    );
  }
}