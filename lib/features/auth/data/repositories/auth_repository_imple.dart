import 'package:fpdart/fpdart.dart';
import 'package:pl_connect_mobile/core/error/exceptions.dart';
import 'package:pl_connect_mobile/core/error/failure.dart';
import 'package:pl_connect_mobile/features/auth/data/data_source/auth_supabase_datasource.dart';
import 'package:pl_connect_mobile/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImplement implements AuthRepository {
  final AuthSupabaseDatasource remoteDataSource;

  AuthRepositoryImplement({required this.remoteDataSource});
  @override
  Future<Either<Failure, String>> loginWithEmailPassword({
    required String name,
    required String email,
  }) {
    // TODO: implement loginWithEmailPassword
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, String>> signupWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final userId = await remoteDataSource.signupWithEmailPassword(
        name: name,
        email: email,
        password: password,
      );
      return right(userId);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}
