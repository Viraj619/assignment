import '../models/singup_model.dart';

abstract class SinUpEvent{}
class SingUser extends SinUpEvent{
  SingModel mSingModel;
  SingUser({required this.mSingModel});
}