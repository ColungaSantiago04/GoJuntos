import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReservasRecord extends FirestoreRecord {
  ReservasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "pasajero" field.
  DocumentReference? _pasajero;
  DocumentReference? get pasajero => _pasajero;
  bool hasPasajero() => _pasajero != null;

  // "ruta" field.
  DocumentReference? _ruta;
  DocumentReference? get ruta => _ruta;
  bool hasRuta() => _ruta != null;

  // "asientos" field.
  int? _asientos;
  int get asientos => _asientos ?? 0;
  bool hasAsientos() => _asientos != null;

  // "preciototal" field.
  double? _preciototal;
  double get preciototal => _preciototal ?? 0.0;
  bool hasPreciototal() => _preciototal != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "fecha_Creacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "fecha_Partida" field.
  DateTime? _fechaPartida;
  DateTime? get fechaPartida => _fechaPartida;
  bool hasFechaPartida() => _fechaPartida != null;

  void _initializeFields() {
    _pasajero = snapshotData['pasajero'] as DocumentReference?;
    _ruta = snapshotData['ruta'] as DocumentReference?;
    _asientos = castToType<int>(snapshotData['asientos']);
    _preciototal = castToType<double>(snapshotData['preciototal']);
    _status = snapshotData['status'] as String?;
    _fechaCreacion = snapshotData['fecha_Creacion'] as DateTime?;
    _fechaPartida = snapshotData['fecha_Partida'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reservas');

  static Stream<ReservasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReservasRecord.fromSnapshot(s));

  static Future<ReservasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReservasRecord.fromSnapshot(s));

  static ReservasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReservasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReservasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReservasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReservasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReservasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReservasRecordData({
  DocumentReference? pasajero,
  DocumentReference? ruta,
  int? asientos,
  double? preciototal,
  String? status,
  DateTime? fechaCreacion,
  DateTime? fechaPartida,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'pasajero': pasajero,
      'ruta': ruta,
      'asientos': asientos,
      'preciototal': preciototal,
      'status': status,
      'fecha_Creacion': fechaCreacion,
      'fecha_Partida': fechaPartida,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReservasRecordDocumentEquality implements Equality<ReservasRecord> {
  const ReservasRecordDocumentEquality();

  @override
  bool equals(ReservasRecord? e1, ReservasRecord? e2) {
    return e1?.pasajero == e2?.pasajero &&
        e1?.ruta == e2?.ruta &&
        e1?.asientos == e2?.asientos &&
        e1?.preciototal == e2?.preciototal &&
        e1?.status == e2?.status &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.fechaPartida == e2?.fechaPartida;
  }

  @override
  int hash(ReservasRecord? e) => const ListEquality().hash([
        e?.pasajero,
        e?.ruta,
        e?.asientos,
        e?.preciototal,
        e?.status,
        e?.fechaCreacion,
        e?.fechaPartida
      ]);

  @override
  bool isValidKey(Object? o) => o is ReservasRecord;
}
