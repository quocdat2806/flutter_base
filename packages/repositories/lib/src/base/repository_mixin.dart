import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';

/// Mixin for every repository implementation.
///
/// [safeCall] turns a call into an [AsyncResult]: repositories never throw.
/// `ApiClient` already maps HTTP errors to [Failure]s (and reports the ones
/// that are bugs, e.g. a response that no longer matches the model). Any
/// other error is a bug in the repository (bad cast, null check...): it
/// becomes an [UnknownFailure] **and** is sent to [UnexpectedErrors] with
/// its stack trace.
///
/// ```dart
/// final class DoctorRepositoryImpl with RepositoryMixin
///     implements DoctorRepository {
///   @override
///   AsyncResult<DoctorModel> byId(int id) => safeCall(
///     () => _api.get('doctors/$id', decoder: Decoders.object(DoctorModel.fromJson)),
///   );
/// }
/// ```
mixin RepositoryMixin {
  AsyncResult<T> safeCall<T>(Future<T> Function() call) =>
      TaskEither<Failure, T>.tryCatch(call, toFailure).run();

  /// Maps any error to a [Failure], reporting non-[Failure] errors (bugs).
  /// A [Failure] passes through: whoever created it already reported it if
  /// needed, so nothing is reported twice.
  static Failure toFailure(Object error, StackTrace stackTrace) {
    if (error is Failure) return error;
    UnexpectedErrors.report(error, stackTrace);
    return UnknownFailure(error.toString());
  }
}
