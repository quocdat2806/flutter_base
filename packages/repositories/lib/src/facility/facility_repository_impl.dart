import 'package:api_client/api_client.dart';
import 'package:core/core.dart';

import '../base/backend_format.dart';
import '../base/repository_mixin.dart';
import 'doctor_model.dart';
import 'facility_model.dart';
import 'facility_repository.dart';
import 'medical_service_model.dart';
import 'specialty_model.dart';

/// Paths of [FacilityRepositoryImpl]; `{id}` is the facility id.
final class FacilityEndpoints {
  const FacilityEndpoints({
    this.facilities = 'facilities',
    this.specialties = 'facilities/{id}/specialties',
    this.services = 'facilities/{id}/services',
    this.doctors = 'facilities/{id}/doctors',
  });

  final String facilities;
  final String specialties;
  final String services;
  final String doctors;
}

// shortcut: no catalog cache (JsonCache lives in the Flutter `storage`
// package, this one is pure Dart); add one if pickers feel slow.
final class FacilityRepositoryImpl
    with RepositoryMixin
    implements FacilityRepository {
  const FacilityRepositoryImpl(
    this._api, {
    this.endpoints = const FacilityEndpoints(),
    this.shape = backendShape,
  });

  final ApiClient _api;
  final FacilityEndpoints endpoints;

  /// Response format; [backendShape] unless the app's backend differs.
  final ResponseShape shape;

  @override
  AsyncResult<Paginated<FacilityModel>> getFacilities({
    int page = 1,
    int size = 20,
  }) => safeCall(
    () => _api.get(
      endpoints.facilities,
      query: shape.pageQuery(page: page, size: size),
      decoder: shape.page(FacilityModel.fromJson),
    ),
  );

  @override
  AsyncResult<Paginated<SpecialtyModel>> getSpecialties({
    required int facilityId,
    int page = 1,
    int size = 20,
  }) => safeCall(
    () => _api.get(
      _path(endpoints.specialties, facilityId),
      query: shape.pageQuery(page: page, size: size),
      decoder: shape.page(SpecialtyModel.fromJson),
    ),
  );

  @override
  AsyncResult<Paginated<MedicalServiceModel>> getServices({
    required int facilityId,
    int? specialtyId,
    String? search,
    int page = 1,
    int size = 20,
  }) {
    final keyword = search?.trim() ?? '';
    return safeCall(
      () => _api.get(
        _path(endpoints.services, facilityId),
        query: {
          'specialtyId': ?specialtyId,
          if (keyword.isNotEmpty) 'search': keyword,
          ...shape.pageQuery(page: page, size: size),
        },
        decoder: shape.page(MedicalServiceModel.fromJson),
      ),
    );
  }

  @override
  AsyncResult<Paginated<DoctorModel>> getDoctors({
    required int facilityId,
    int? specialtyId,
    int page = 1,
    int size = 20,
  }) => safeCall(
    () => _api.get(
      _path(endpoints.doctors, facilityId),
      query: {
        'specialtyId': ?specialtyId,
        ...shape.pageQuery(page: page, size: size),
      },
      decoder: shape.page(DoctorModel.fromJson),
    ),
  );

  static String _path(String template, int id) =>
      template.replaceAll('{id}', '$id');
}
