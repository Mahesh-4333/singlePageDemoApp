import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:single_page_implementation/cubit/user_info/user_info_state.dart';

class PersonalInfoCubit extends Cubit<PersonalInfoState> {
  PersonalInfoCubit() : super(const PersonalInfoState());

  void selectGender(String gender) => emit(state.copyWith(selectedGender: gender));

  void changeHeightUnit(String unit) => emit(state.copyWith(heightUnit: unit));

  void changeWeightUnit(String unit) => emit(state.copyWith(weightUnit: unit));

  void updateHeight(String height) => emit(state.copyWith(height: height));

  void updateWeight(String weight) => emit(state.copyWith(weight: weight));

  void updateAge(String age) => emit(state.copyWith(age: age));

  void updateTempPickerValue(String value) => emit(state.copyWith(pickerTempValue: value));
}
