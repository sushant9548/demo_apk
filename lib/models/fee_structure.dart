class FeeStructure {
  final String id;
  final String className;
  final double tuitionFee;
  final double transportFee;
  final double examinationFee;
  final double computerFee;
  final double miscellaneousFee;
  final double totalFee;

  FeeStructure({
    required this.id,
    required this.className,
    required this.tuitionFee,
    required this.transportFee,
    required this.examinationFee,
    required this.computerFee,
    required this.miscellaneousFee,
    required this.totalFee,
  });

  // Factory constructor to create a FeeStructure from JSON
  factory FeeStructure.fromJson(Map<String, dynamic> json) {
    return FeeStructure(
      id: json['id'] as String,
      className: json['className'] as String,
      tuitionFee: (json['tuitionFee'] as num).toDouble(),
      transportFee: (json['transportFee'] as num).toDouble(),
      examinationFee: (json['examinationFee'] as num).toDouble(),
      computerFee: (json['computerFee'] as num).toDouble(),
      miscellaneousFee: (json['miscellaneousFee'] as num).toDouble(),
      totalFee: (json['totalFee'] as num).toDouble(),
    );
  }

  // Method to convert a FeeStructure to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'className': className,
      'tuitionFee': tuitionFee,
      'transportFee': transportFee,
      'examinationFee': examinationFee,
      'computerFee': computerFee,
      'miscellaneousFee': miscellaneousFee,
      'totalFee': totalFee,
    };
  }
}