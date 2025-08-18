class User {
  final int? id;
  final String email;
  final String? project;
  final double? rate;
  final String? designation;
  final String? inital;
  final String firstName;
  final String lastName;
  final int accLvl;
  final bool isActive;
  final bool isStaff;

  User({
    this.id,
    required this.email,
    this.project = '',
    this.rate = 0.0,
    this.designation = '',
    this.inital = '',
    required this.firstName,
    required this.lastName,
    required this.accLvl,
    this.isActive = false,
    this.isStaff = false,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      project: json['project'] ?? '',
      rate: json['rate'] is num ? (json['rate'] as num).toDouble() : 0.0,
      designation: json['designation'] ?? '',
      inital: json['inital'] ?? '',
      firstName: json['first_name'],
      lastName: json['last_name'],
      accLvl: json['acc_lvl'],
      isActive: json['is_active'] ?? false,
      isStaff: json['is_staff'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'email': email,
      'project': project,
      'rate': rate,
      'designation': designation,
      'inital': inital,
      'first_name': firstName,
      'last_name': lastName,
      'acc_lvl': accLvl,
      'is_active': isActive,
      'is_staff': isStaff,
    };
  }

  User copyWith({
    int? id,
    String? email,
    String? project,
    double? rate,
    String? designation,
    String? inital,
    String? firstName,
    String? lastName,
    int? accLvl,
    bool? isActive,
    bool? isStaff,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      project: project ?? this.project,
      rate: rate ?? this.rate,
      designation: designation ?? this.designation,
      inital: inital ?? this.inital,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      accLvl: accLvl ?? this.accLvl,
      isActive: isActive ?? this.isActive,
      isStaff: isStaff ?? this.isStaff,
    );
  }
}
