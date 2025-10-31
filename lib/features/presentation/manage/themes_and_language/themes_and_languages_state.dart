part of 'themes_and_languages_cubit.dart';

class ThemesAndLanguagesState extends Equatable {
  final String languageCode;
  final int themeCurrentIndex;

  const ThemesAndLanguagesState({this.languageCode = 'en', this.themeCurrentIndex = 0});

  @override
  List<Object> get props => [languageCode, themeCurrentIndex];

  ThemesAndLanguagesState copyWith({String? languageCode, int? themeCurrentIndex}) => ThemesAndLanguagesState(
    languageCode: languageCode ?? this.languageCode,
    themeCurrentIndex: themeCurrentIndex ?? this.themeCurrentIndex,
  );
}