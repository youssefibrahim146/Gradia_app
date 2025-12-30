import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/settings/data/models/setting_language_model.dart';

class SettingLanguageCubit extends Cubit<List> {
  SettingLanguageCubit() : super(["", false]);

  final List<SettingLanguageModel> languages = [SettingLanguageModel(name: "عربي", flag: "🇪🇬", code: "ar"), SettingLanguageModel(name: "English", flag: "🇬🇧", code: "en")];

  void changeLanguage(String language) {
    emit([language, state[1]]);
  }

  void changeState() {
    emit([state[0], !state[1]]);
  }
}
