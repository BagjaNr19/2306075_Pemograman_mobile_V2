class Participant {
  final int? id;
  final String name;
  final String role;
  final bool isReady;

  Participant({
    this.id,
    required this.name, 
    required this.role, 
    required this.isReady
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['id'],
      name: json['name'] ?? json['username'] ?? 'Unknown',
      // API tak punya role & isReady, kita mock saja
      role: json['company'] != null ? json['company']['name'] : 'Member',
      isReady: true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'username': name, // Kirim sebagai username ke API
      'company': {
        'name': role,
      },
      'isReady': isReady,
    };
  }
}