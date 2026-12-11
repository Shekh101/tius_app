// User Model

class AppUser {
  final String id;
  final String password;
  final String name;
  final String role;

  const AppUser({
    required this.id,
    required this.password,
    required this.name,
    required this.role,
  });
}

// Sample Student and Teacher Accounts

const List<AppUser> sampleUsers = [

  // STUDENT ACCOUNT

  AppUser(
    id: '202400123',
    password: 'student123',
    name: 'Ahmed Mohammed',
    role: 'student',
  ),

  // TEACHER ACCOUNT

  AppUser(
    id: '100100',
    password: 'teacher123',
    name: 'Dr. Mohammed',
    role: 'teacher',
  ),

];