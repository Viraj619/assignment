abstract class SignUpState{}
class InitialSingState extends SignUpState{}
class LoadingSingState extends SignUpState{}
class SuccessSingState extends SignUpState{}
class FailureSingState extends SignUpState{
  String error;
  FailureSingState({required this.error});
}