import '../domain/domain.dart';
import '../models/models.dart';
import 'repository.dart';

class CasesRepository extends BaseRepository<CaseModel> {
  CasesRepository(super.dataSource);
}
