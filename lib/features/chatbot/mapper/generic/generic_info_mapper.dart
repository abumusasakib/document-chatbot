import 'package:document_chatbot/features/chatbot/data/model/generic/generic_info_model.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/generic/generic_info_entity.dart';

abstract class GenericInfoMapper {
  GenericInfoEntity fromModel(GenericInfoModel genericInfoModel);
  GenericInfoModel toModel(GenericInfoEntity genericInfoEntity);
}

class GenericInfoMapperImpl extends GenericInfoMapper {
  @override
  GenericInfoEntity fromModel(GenericInfoModel genericInfoModel) {
    final genericInfoEntity = GenericInfoEntity(
      genericText: genericInfoModel.genericText,
      recipientId: genericInfoModel.recipientId,
    );
    return genericInfoEntity;
  }

  @override
  GenericInfoModel toModel(GenericInfoEntity genericInfoEntity) {
    final genericInfoModel = GenericInfoModel(
      genericText: genericInfoEntity.genericText,
      recipientId: genericInfoEntity.recipientId,
    );
    return genericInfoModel;
  }
}
