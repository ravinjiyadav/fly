import 'crud_operation.dart';
import 'id_extractor_manager.dart';

class TableBox<T> extends CrudOperation<T> {
  TableBox(super.localStore);

  @override
  int extractId(T value) => IdExtractorManager.parseId(value);
}
