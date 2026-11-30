import 'package:freezed_annotation/freezed_annotation.dart';

import '../error/failure.dart';
import 'paginated.dart';

part 'page_load_state.freezed.dart';

enum LoadStatus { initial, loading, success, error }

/// A paginated list as held in bloc state: what is loaded so far ([data]),
/// whether the first page / a next page is loading, and the last error.
///
/// The selected item is not part of it: keep it next to it in the state.
///
/// ```dart
/// emit(state.copyWith(doctors: state.doctors.loading()));
/// final r = await repo.getDoctors(page: 1);
/// emit(state.copyWith(doctors: r.match(state.doctors.failed, state.doctors.loaded)));
/// ```
@freezed
abstract class PageLoadState<T> with _$PageLoadState<T> {
  const factory PageLoadState({
    @Default(LoadStatus.initial) LoadStatus status,
    Paginated<T>? data,
    @Default(false) bool isLoadingMore,
    Failure? failure,
  }) = _PageLoadState<T>;

  const PageLoadState._();

  List<T> get items => data?.items ?? const [];

  /// Page to ask for next.
  int get nextPage => data?.nextPage ?? 1;

  bool get hasMore => data?.hasMore ?? false;

  /// A next page exists and none is loading. Also true after a failed next
  /// page, so the user can retry.
  bool get canLoadMore => data != null && hasMore && !isLoadingMore;

  /// First page is loading; keeps the current items.
  PageLoadState<T> loading() =>
      copyWith(status: LoadStatus.loading, failure: null);

  /// A next page is loading.
  PageLoadState<T> loadingMore() => copyWith(isLoadingMore: true, failure: null);

  /// First page arrived: replaces everything.
  PageLoadState<T> loaded(Paginated<T> page) =>
      PageLoadState(status: LoadStatus.success, data: page);

  /// Next page arrived: appended to [data].
  PageLoadState<T> appended(Paginated<T> page) => copyWith(
    status: LoadStatus.success,
    data: data?.merge(page) ?? page,
    isLoadingMore: false,
    failure: null,
  );

  /// Loading failed; items loaded so far stay.
  PageLoadState<T> failed(Failure failure) => copyWith(
    status: LoadStatus.error,
    isLoadingMore: false,
    failure: failure,
  );
}
