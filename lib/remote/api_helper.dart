import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart'as httpClient;
import 'exception_page.dart';


class ApiHelper{

  /// post api
  Future<dynamic>postAPI({required String url,
    Map<String,dynamic>?mBodyParams})
  async{
    var resPost=await httpClient.post(Uri.parse(url),
    body: mBodyParams!=null?jsonEncode(mBodyParams):null);
    try{
    return returnResponse(resPost);
    }on SocketException catch(e){
    FetchException(mError: "No Internet");
    }
  }

  ///
  Future<void> socialLoginAPI({
    required String provider,
    required String token,
  })
  async {

    try {

      var url = Uri.parse(
          "https://yourapi.com/api/social-login");

      var response = await httpClient.post(
        url,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "provider": provider,
          "token": token,
        }),
      );

      if (response.statusCode == 200) {

        var data = jsonDecode(response.body);

        print("Login Success");

        print(data);

        String appToken = data["token"];

        print("App Token: $appToken");

        /// Save token in SharedPreferences if needed

      }
      else {
        print("Login Failed");
        print(response.body);
      }

    } catch (e) {
      print("API Error: $e");
    }

  }


  /// return response
  dynamic returnResponse(httpClient.Response response){
    switch(response.statusCode){
      case 200:
        var mData=jsonDecode(response.body);
        return mData;
      case 400:
        throw BedRequestException(mError:response.body.toString(),);
      case 401:
      case 403:
        throw UnauthorisedException(mError: response.body.toString());
      case 500:
      default:
        throw FetchException(mError: "Error Occurred while communicating with statusCode${response.statusCode.toString()}");
    }
  }
}