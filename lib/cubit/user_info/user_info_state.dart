class PersonalInfoState {
  final String selectedGender;
  final String heightUnit;
  final String weightUnit;
  final String height;
  final String weight;
  final String age;
  final String pickerTempValue;

  const PersonalInfoState({
    this.selectedGender = 'Male',
    this.heightUnit = 'in',
    this.weightUnit = 'kg',
    this.height = '',
    this.weight = '',
    this.age = '',
    this.pickerTempValue = '00',
  });

  PersonalInfoState copyWith({
    String? selectedGender,
    String? heightUnit,
    String? weightUnit,
    String? height,
    String? weight,
    String? age,
    String? pickerTempValue,
  }) {
    return PersonalInfoState(
      selectedGender: selectedGender ?? this.selectedGender,
      heightUnit: heightUnit ?? this.heightUnit,
      weightUnit: weightUnit ?? this.weightUnit,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
      pickerTempValue: pickerTempValue ?? this.pickerTempValue,
    );
  }
}
