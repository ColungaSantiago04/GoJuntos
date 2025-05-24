// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VehiculoStruct extends FFFirebaseStruct {
  VehiculoStruct({
    String? modelo,
    String? placa,
    String? color,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _modelo = modelo,
        _placa = placa,
        _color = color,
        super(firestoreUtilData);

  // "modelo" field.
  String? _modelo;
  String get modelo => _modelo ?? '';
  set modelo(String? val) => _modelo = val;

  bool hasModelo() => _modelo != null;

  // "placa" field.
  String? _placa;
  String get placa => _placa ?? '';
  set placa(String? val) => _placa = val;

  bool hasPlaca() => _placa != null;

  // "color" field.
  String? _color;
  String get color => _color ?? '';
  set color(String? val) => _color = val;

  bool hasColor() => _color != null;

  static VehiculoStruct fromMap(Map<String, dynamic> data) => VehiculoStruct(
        modelo: data['modelo'] as String?,
        placa: data['placa'] as String?,
        color: data['color'] as String?,
      );

  static VehiculoStruct? maybeFromMap(dynamic data) =>
      data is Map ? VehiculoStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'modelo': _modelo,
        'placa': _placa,
        'color': _color,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'modelo': serializeParam(
          _modelo,
          ParamType.String,
        ),
        'placa': serializeParam(
          _placa,
          ParamType.String,
        ),
        'color': serializeParam(
          _color,
          ParamType.String,
        ),
      }.withoutNulls;

  static VehiculoStruct fromSerializableMap(Map<String, dynamic> data) =>
      VehiculoStruct(
        modelo: deserializeParam(
          data['modelo'],
          ParamType.String,
          false,
        ),
        placa: deserializeParam(
          data['placa'],
          ParamType.String,
          false,
        ),
        color: deserializeParam(
          data['color'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'VehiculoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is VehiculoStruct &&
        modelo == other.modelo &&
        placa == other.placa &&
        color == other.color;
  }

  @override
  int get hashCode => const ListEquality().hash([modelo, placa, color]);
}

VehiculoStruct createVehiculoStruct({
  String? modelo,
  String? placa,
  String? color,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    VehiculoStruct(
      modelo: modelo,
      placa: placa,
      color: color,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

VehiculoStruct? updateVehiculoStruct(
  VehiculoStruct? vehiculo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    vehiculo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addVehiculoStructData(
  Map<String, dynamic> firestoreData,
  VehiculoStruct? vehiculo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (vehiculo == null) {
    return;
  }
  if (vehiculo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && vehiculo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final vehiculoData = getVehiculoFirestoreData(vehiculo, forFieldValue);
  final nestedData = vehiculoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = vehiculo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getVehiculoFirestoreData(
  VehiculoStruct? vehiculo, [
  bool forFieldValue = false,
]) {
  if (vehiculo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(vehiculo.toMap());

  // Add any Firestore field values
  vehiculo.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getVehiculoListFirestoreData(
  List<VehiculoStruct>? vehiculos,
) =>
    vehiculos?.map((e) => getVehiculoFirestoreData(e, true)).toList() ?? [];
