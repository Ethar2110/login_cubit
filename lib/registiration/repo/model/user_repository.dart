
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import '../../cache/cache_helper.dart';
import '../../core/api/api_consumer.dart';
import '../../core/api/enpoints.dart';
import '../../core/errors/exeptions.dart';
import '../../core/functions/upload_image_to_api.dart';
import '../../models/signIn_model.dart';
import '../../models/sign_up_model.dart';
import '../../models/user_profile_model.dart';

class UserRepository {
  final ApiConsumer api;

  UserRepository({required this.api});

  Future<Either<String, SignInModel>> signIn(
      {required String email, required String password}) async {
    try {
      final response = await api.post(
          EndPoint.signIn,
          data: {
            ApiKey.email: email,
            ApiKey.password: password,

          }
      );
      final user = SignInModel.fromJson(response);
      final decodedToken = JwtDecoder.decode(user.token);
      CacheHelper().saveData(key: ApiKey.token, value: user.token);
      CacheHelper().saveData(key: ApiKey.id, value: decodedToken['id']);
      return Right(user);
    } on ServerEcxeption catch (e) {
      return Left(e.errorModel.errorMessage);
    }
  }

  Future<Either<String, SignUpModel>> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
    required XFile profilePic,

  }) async {
    try {
      final response = await api.post(EndPoint.signUp,
          isFormData: true,
          data: {
            ApiKey.name: name,
            ApiKey.phone: phone,
            ApiKey.email: email,
            ApiKey.password: password,
            ApiKey.confirmPassword: confirmPassword,
            ApiKey
                .location: '{"name":"methalfa","address":"meet halfa","coordinates":[30.1572709,31.224779]}',
            ApiKey.profilePic: await uploadImageToApi(profilePic)
          });

      if (response == null) {
        return const Left("Something went wrong. Please try again.");
      }

      final signUpModel = SignUpModel.fromJson(response);
      return Right(signUpModel);
    } on ServerEcxeption catch (e) {
      return Left(e.errorModel.errorMessage);
    }
  }



  Future<Either<String, UserModel>> getUserProfile()async{
    try {
      final response = await api.get(
          EndPoint.getUserDataEndPoint(CacheHelper().getData(key: ApiKey.id),)
      );
      return Right(UserModel.fromJson(response));
    } on ServerEcxeption catch (e) {
      return Left(e.errorModel.errorMessage);
    }
  }




}