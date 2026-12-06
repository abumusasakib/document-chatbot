import 'package:freezed_annotation/freezed_annotation.dart';

part 'left_loader_entity.freezed.dart';

@freezed
abstract class LeftLoaderEntity with _$LeftLoaderEntity {
  const factory LeftLoaderEntity({
    required bool isLoading,
  }) = _LeftLoaderEntity;

  const factory LeftLoaderEntity.right({
    required bool isLoading,
  }) = RightLoaderEntity;

  const factory LeftLoaderEntity.loader({
    required bool isLoading,
  }) = LoaderEntity;
}
