import 'package:core/core.dart';

import 'doctor_model.dart';
import 'facility_model.dart';
import 'medical_service_model.dart';
import 'specialty_model.dart';

/// Facilities and their booking catalog (specialties, services, doctors).
abstract interface class FacilityRepository {
  AsyncResult<Paginated<FacilityModel>> getFacilities({
    int page = 1,
    int size = 20,
  });

  AsyncResult<Paginated<SpecialtyModel>> getSpecialties({
    required int facilityId,
    int page = 1,
    int size = 20,
  });

  /// [specialtyId]: only services of that specialty. [search]: name
  /// keyword, blank ⇒ no filter.
  AsyncResult<Paginated<MedicalServiceModel>> getServices({
    required int facilityId,
    int? specialtyId,
    String? search,
    int page = 1,
    int size = 20,
  });

  /// [specialtyId]: only doctors of that specialty.
  AsyncResult<Paginated<DoctorModel>> getDoctors({
    required int facilityId,
    int? specialtyId,
    int page = 1,
    int size = 20,
  });
}
