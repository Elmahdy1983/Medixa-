const double bodyMapWidth = 180;
const double bodyMapHeight = 340;

class ZoneShape {
  final double left;
  final double top;
  final double width;
  final double height;
  final double radius;

  const ZoneShape(this.left, this.top, this.width, this.height,
      {this.radius = 12});
}

class BodyZoneModel {
  final String id;
  final String label;
  final List<ZoneShape> shapes;

  const BodyZoneModel({
    required this.id,
    required this.label,
    required this.shapes,
  });
}

// الرأس والرقبة والجذع
const _head = ZoneShape(67, 0, 46, 46, radius: 23);
const _neck = ZoneShape(73, 46, 34, 22, radius: 9);
const _torsoUpper = ZoneShape(40, 70, 100, 66, radius: 18);
const _torsoLower = ZoneShape(46, 140, 88, 66, radius: 16);

const _arms = [
  ZoneShape(6, 70, 28, 136, radius: 14),
  ZoneShape(146, 70, 28, 136, radius: 14),
];

// الركبتين (في النص بين الفخذ والساق)
const _knees = [
  ZoneShape(48, 252, 40, 30, radius: 14),
  ZoneShape(92, 252, 40, 30, radius: 14),
];

// الفخذين والساقين (من غير الركبة)
const _legs = [
  ZoneShape(48, 212, 40, 38, radius: 14),
  ZoneShape(92, 212, 40, 38, radius: 14),
  ZoneShape(48, 284, 40, 56, radius: 14),
  ZoneShape(92, 284, 40, 56, radius: 14),
];

// الأنف والقلب أمام بس، والكلى خلف بس.
// الجلد والأعراض العامة بيتختاروا من الأزرار تحت المجسم (من غير شكل عليه).
const bodyFrontZones = [
  BodyZoneModel(id: 'head', label: 'الرأس', shapes: [_head]),
  BodyZoneModel(id: 'nose', label: 'الأنف', shapes: []),
  BodyZoneModel(id: 'neck', label: 'الرقبة', shapes: [_neck]),
  BodyZoneModel(id: 'chest', label: 'الصدر', shapes: [_torsoUpper]),
  BodyZoneModel(id: 'heart', label: 'القلب', shapes: []),
  BodyZoneModel(id: 'abdomen', label: 'البطن', shapes: [_torsoLower]),
  BodyZoneModel(id: 'arms', label: 'الذراع', shapes: _arms),
  BodyZoneModel(id: 'knees', label: 'الركبة', shapes: _knees),
  BodyZoneModel(id: 'legs', label: 'الساق', shapes: _legs),
  BodyZoneModel(id: 'skin', label: 'الجلد', shapes: []),
  BodyZoneModel(id: 'general', label: 'أعراض عامة', shapes: []),
];

const bodyBackZones = [
  BodyZoneModel(id: 'head', label: 'الرأس', shapes: [_head]),
  BodyZoneModel(id: 'neck', label: 'الرقبة', shapes: [_neck]),
  BodyZoneModel(
      id: 'back', label: 'الظهر', shapes: [_torsoUpper, _torsoLower]),
  BodyZoneModel(id: 'kidney', label: 'الكلى', shapes: []),
  BodyZoneModel(id: 'arms', label: 'الذراع', shapes: _arms),
  BodyZoneModel(id: 'knees', label: 'الركبة', shapes: _knees),
  BodyZoneModel(id: 'legs', label: 'الساق', shapes: _legs),
  BodyZoneModel(id: 'skin', label: 'الجلد', shapes: []),
  BodyZoneModel(id: 'general', label: 'أعراض عامة', shapes: []),
];