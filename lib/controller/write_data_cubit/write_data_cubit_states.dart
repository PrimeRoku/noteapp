abstract class WriteDataCubitStates {}

class WriteDataInitialState extends WriteDataCubitStates {}

class WriteDataLoadingState extends WriteDataCubitStates {}

class WriteDataSuccessState extends WriteDataCubitStates {}

class WriteDataFailedState extends WriteDataCubitStates {
  final String errorMessage;

  WriteDataFailedState({required this.errorMessage});
}


