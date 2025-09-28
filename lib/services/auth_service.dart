class AuthService {
  // Dummy authentication for demo
  static const Map<String, String> _credentials = {
    'admin': 'admin123',
    'teacher': 'teacher123',
    'parent': 'parent123',
    'student': 'student123',
  };

  static const Map<String, String> _userRoles = {
    'admin': 'Administrator',
    'teacher': 'Teacher',
    'parent': 'Parent',
    'student': 'Student',
  };

  // Simulate login
  Future<Map<String, dynamic>?> login(String username, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (_credentials.containsKey(username) && _credentials[username] == password) {
      return {
        'username': username,
        'role': _userRoles[username],
      };
    }
    return null;
  }

  // Simulate logout
  Future<void> logout() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    // In a real app, you would clear tokens, etc.
  }
}