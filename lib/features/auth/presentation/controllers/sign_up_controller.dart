import 'package:e_commerce/core/models/network_response.dart';
import 'package:e_commerce/core/services/network_caller.dart';
import 'package:e_commerce/features/auth/data/models/sign_up_request_model.dart';
import 'package:get/get.dart';

import '../../../../app/urls.dart';

class SignUpController extends GetxController {
  bool _SignUpInProgress = false;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool get SignUpInProgress => _SignUpInProgress;

  Future<bool> signUp(SignUpRequestModel model) async {
    bool isSuccess = false;
    _SignUpInProgress = true;
    update();
    final NetworkResponse response = await Get.find<NetworkCaller>()
        .postRequest(url: Urls.signUpUrl, body: model.toJson());

    if(response.isSuccess){
      _errorMessage = null;
      isSuccess = true;
    } else {
      _errorMessage = response.body?['msg'] ??response.errorMessage;
    }
    _SignUpInProgress = false;
    update();
    return isSuccess;
  }
}



