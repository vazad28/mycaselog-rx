abstract class Repository {}

class BaseRepository extends Repository {
  BaseRepository({required this.dataSource});
  DataSource dataSource;
}

class CasesRepository extends BaseRepository {}
