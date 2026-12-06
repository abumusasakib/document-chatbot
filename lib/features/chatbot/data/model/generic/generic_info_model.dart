import 'package:freezed_annotation/freezed_annotation.dart';

part 'generic_info_model.freezed.dart';
part 'generic_info_model.g.dart';

@freezed
abstract class GenericInfoModel with _$GenericInfoModel {
  const factory GenericInfoModel({
    required String recipientId,
    required String genericText,
  }) = _GenericInfoModel;

  factory GenericInfoModel.fromJson(Map<String, dynamic> json) =>
      _$GenericInfoModelFromJson(json);
}
