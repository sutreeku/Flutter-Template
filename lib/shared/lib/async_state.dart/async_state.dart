import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:komandor_start/shared/api/app_exception.dart';

part 'async_state.freezed.dart';

@freezed
abstract class AsyncState<T> with _$AsyncState<T> {
  const factory AsyncState({
    required T data,
    @Default(false) bool isLoading,
    AppException? error,
  }) = _AsyncState<T>;
}