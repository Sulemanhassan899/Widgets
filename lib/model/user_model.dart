class UserModel {
  String? user_id,
      email,
      full_name,
      phone,
      profile_image,
      signup_method,
      device_token,
      language,
      gender;
  int? height, age, weight;
  double? bmi;
  List<String>? goals;
  List<String>? medical_conditions;

  DateTime? dob, joined_on, created_at;
  bool? is_online;

  // Constructor
  UserModel({
    this.user_id,
    this.email,
    this.full_name,
    this.phone,
    this.profile_image,
    this.signup_method,
    this.device_token,
    this.language,
    this.gender,
    this.height,
    this.age,
    this.weight,
    this.goals,
    this.medical_conditions,
    this.dob,
    this.joined_on,
    this.is_online,
    this.created_at,
    this.bmi,
  });

  // Factory method to create a UserModel instance from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
        user_id: json['user_id'],
        email: json['email'],
        full_name: json['full_name'],
        phone: json['phone'],
        profile_image: json['profile_image'],
        signup_method: json['signup_method'],
        device_token: json['device_token'],
        language: json['language'],
        gender: json['gender'],
        height: json['height'] != null
            ? int.tryParse(json['height'].toString())
            : null,
        age: json['age'] != null ? int.tryParse(json['age'].toString()) : null,
        weight: json['weight'] != null
            ? int.tryParse(json['weight'].toString())
            : null,
        bmi: json['bmi'] != null
            ? double.tryParse(json['bmi'].toString())
            : null,
        goals: json['goals'] != null ? List<String>.from(json['goals']) : null,
        medical_conditions: json['medical_conditions'] != null
            ? List<String>.from(json['medical_conditions'])
            : null,
        dob: json['dob'] != null ? DateTime.parse(json['dob']) : null,
        joined_on: json['joined_on'] != null
            ? DateTime.parse(json['joined_on'])
            : null,
        is_online: json['is_online'],
        created_at: json['created_at'] != null
            ? DateTime.parse(json['created_at'])
            : null);
  }

  // Method to convert UserModel instance to JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (user_id != null) data['user_id'] = user_id;
    if (email != null) data['email'] = email;
    if (full_name != null) data['full_name'] = full_name;
    if (phone != null) data['phone'] = phone;
    if (profile_image != null) data['profile_image'] = profile_image;
    if (signup_method != null) data['signup_method'] = signup_method;
    if (device_token != null) data['device_token'] = device_token;
    if (language != null) data['language'] = language;
    if (gender != null) data['gender'] = gender;
    if (height != null) data['height'] = height;
    if (age != null) data['age'] = age;
    if (weight != null) data['weight'] = weight;
    if (goals != null) data['goals'] = goals;
    if (medical_conditions != null) {
      data['medical_conditions'] = medical_conditions;
    }
    if (dob != null) data['dob'] = dob!.toIso8601String();
    if (joined_on != null) data['joined_on'] = joined_on!.toIso8601String();
    if (is_online != null) data['is_online'] = is_online;
    data['created_at'] = null;
    return data;
  }
}
