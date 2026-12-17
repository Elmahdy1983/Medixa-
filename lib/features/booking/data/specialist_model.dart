class SpecialistModel {
  final String name;
  final String role;
  final double rating;

  const SpecialistModel({
    required this.name,
    required this.role,
    required this.rating,
  });
}

// TODO: استبدليه ببيانات الأخصائي من الـ API
const assignedSpecialist = SpecialistModel(
  name: 'أ. محمد المهدي',
  role: 'أخصائي سحب عينات',
  rating: 4.9,
);