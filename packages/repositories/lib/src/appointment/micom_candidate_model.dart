import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'micom_candidate_model.freezed.dart';
part 'micom_candidate_model.g.dart';

/// MICOM patient record staff can pick when an appointment is
/// `WAITING_PATIENT` (`micomCandidates[]`, staff only).
@freezed
abstract class MicomCandidateModel with _$MicomCandidateModel {
  const factory MicomCandidateModel({
    /// PTNID, always at the appointment's facility.
    required String ptnid,
    @Default('') String fullName,

    /// `dd/MM/yyyy`; `01/01/yyyy` may mean only the year is known, so it is
    /// kept as text.
    String? dob,

    /// `MALE` | `FEMALE`; `null` when MICOM has something else.
    String? gender,
    String? phone,
    String? address,

    /// `MULTIPLE_FULL_MATCH` | `PHONE_MATCH` | `NAME_DOB_MATCH`.
    String? reason,
  }) = _MicomCandidateModel;

  factory MicomCandidateModel.fromJson(Map<String, dynamic> json) =>
      _$MicomCandidateModelFromJson(json);
}

/// Missing / wrong type ⇒ `[]`; broken items or items without `ptnid` are
/// skipped instead of failing the whole appointment.
List<MicomCandidateModel> parseMicomCandidates(Object? json) {
  if (json is! List) return const [];
  final candidates = <MicomCandidateModel>[];
  for (final item in json) {
    if (item is! Map) continue;
    try {
      final c = MicomCandidateModel.fromJson(Map<String, dynamic>.from(item));
      if (c.ptnid.trim().isNotEmpty) candidates.add(c);
    } catch (e) {
      log.w('Skip malformed micomCandidates item: $e');
    }
  }
  return candidates;
}
