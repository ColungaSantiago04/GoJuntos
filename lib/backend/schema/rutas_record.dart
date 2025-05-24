import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RutasRecord extends FirestoreRecord {
  RutasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "conductor" field.
  DocumentReference? _conductor;
  DocumentReference? get conductor => _conductor;
  bool hasConductor() => _conductor != null;

  // "origenString" field.
  String? _origenString;
  String get origenString => _origenString ?? '';
  bool hasOrigenString() => _origenString != null;

  // "origenLatLng" field.
  LatLng? _origenLatLng;
  LatLng? get origenLatLng => _origenLatLng;
  bool hasOrigenLatLng() => _origenLatLng != null;

  // "destinoString" field.
  String? _destinoString;
  String get destinoString => _destinoString ?? '';
  bool hasDestinoString() => _destinoString != null;

  // "destinoLatLng" field.
  LatLng? _destinoLatLng;
  LatLng? get destinoLatLng => _destinoLatLng;
  bool hasDestinoLatLng() => _destinoLatLng != null;

  // "horadepartida" field.
  DateTime? _horadepartida;
  DateTime? get horadepartida => _horadepartida;
  bool hasHoradepartida() => _horadepartida != null;

  // "asientosdisponibles" field.
  int? _asientosdisponibles;
  int get asientosdisponibles => _asientosdisponibles ?? 0;
  bool hasAsientosdisponibles() => _asientosdisponibles != null;

  // "vehiculo" field.
  VehiculoStruct? _vehiculo;
  VehiculoStruct get vehiculo => _vehiculo ?? VehiculoStruct();
  bool hasVehiculo() => _vehiculo != null;

  // "fecha_Creacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "precioporasiento" field.
  double? _precioporasiento;
  double get precioporasiento => _precioporasiento ?? 0.0;
  bool hasPrecioporasiento() => _precioporasiento != null;

  void _initializeFields() {
    _conductor = snapshotData['conductor'] as DocumentReference?;
    _origenString = snapshotData['origenString'] as String?;
    _origenLatLng = snapshotData['origenLatLng'] as LatLng?;
    _destinoString = snapshotData['destinoString'] as String?;
    _destinoLatLng = snapshotData['destinoLatLng'] as LatLng?;
    _horadepartida = snapshotData['horadepartida'] as DateTime?;
    _asientosdisponibles = castToType<int>(snapshotData['asientosdisponibles']);
    _vehiculo = snapshotData['vehiculo'] is VehiculoStruct
        ? snapshotData['vehiculo']
        : VehiculoStruct.maybeFromMap(snapshotData['vehiculo']);
    _fechaCreacion = snapshotData['fecha_Creacion'] as DateTime?;
    _precioporasiento = castToType<double>(snapshotData['precioporasiento']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('rutas');

  static Stream<RutasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RutasRecord.fromSnapshot(s));

  static Future<RutasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RutasRecord.fromSnapshot(s));

  static RutasRecord fromSnapshot(DocumentSnapshot snapshot) => RutasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RutasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RutasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RutasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RutasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRutasRecordData({
  DocumentReference? conductor,
  String? origenString,
  LatLng? origenLatLng,
  String? destinoString,
  LatLng? destinoLatLng,
  DateTime? horadepartida,
  int? asientosdisponibles,
  VehiculoStruct? vehiculo,
  DateTime? fechaCreacion,
  double? precioporasiento,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'conductor': conductor,
      'origenString': origenString,
      'origenLatLng': origenLatLng,
      'destinoString': destinoString,
      'destinoLatLng': destinoLatLng,
      'horadepartida': horadepartida,
      'asientosdisponibles': asientosdisponibles,
      'vehiculo': VehiculoStruct().toMap(),
      'fecha_Creacion': fechaCreacion,
      'precioporasiento': precioporasiento,
    }.withoutNulls,
  );

  // Handle nested data for "vehiculo" field.
  addVehiculoStructData(firestoreData, vehiculo, 'vehiculo');

  return firestoreData;
}

class RutasRecordDocumentEquality implements Equality<RutasRecord> {
  const RutasRecordDocumentEquality();

  @override
  bool equals(RutasRecord? e1, RutasRecord? e2) {
    return e1?.conductor == e2?.conductor &&
        e1?.origenString == e2?.origenString &&
        e1?.origenLatLng == e2?.origenLatLng &&
        e1?.destinoString == e2?.destinoString &&
        e1?.destinoLatLng == e2?.destinoLatLng &&
        e1?.horadepartida == e2?.horadepartida &&
        e1?.asientosdisponibles == e2?.asientosdisponibles &&
        e1?.vehiculo == e2?.vehiculo &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.precioporasiento == e2?.precioporasiento;
  }

  @override
  int hash(RutasRecord? e) => const ListEquality().hash([
        e?.conductor,
        e?.origenString,
        e?.origenLatLng,
        e?.destinoString,
        e?.destinoLatLng,
        e?.horadepartida,
        e?.asientosdisponibles,
        e?.vehiculo,
        e?.fechaCreacion,
        e?.precioporasiento
      ]);

  @override
  bool isValidKey(Object? o) => o is RutasRecord;
}
