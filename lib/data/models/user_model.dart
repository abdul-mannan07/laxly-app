import 'package:hive/hive.dart';

class UserModel extends HiveObject {
  String id; // UUID
  String name;
  String email;
  String? phoneNumber;
  String? country;
  String password;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.country,
    required this.password,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id']?.toString() ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phoneNumber: map['phoneNumber'],
      country: map['country'],
      password: map['password'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'country': country,
      'password': password,
    };
  }

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email)';
  }
}

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 1; // Must be unique for Hive

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };

    return UserModel(
      id: (fields[0] as String?) ?? '', // default empty string if null
      name: (fields[1] as String?) ?? '',
      email: (fields[2] as String?) ?? '',
      phoneNumber: fields[3] as String?, // optional
      country: fields[4] as String?, // optional
      password: (fields[5] as String?) ?? '',
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(6) // Number of fields
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.phoneNumber)
      ..writeByte(4)
      ..write(obj.country)
      ..writeByte(5)
      ..write(obj.password);
  }
}
