import 'package:mobx/mobx.dart';

part 'portfolio_store.g.dart';

enum Section { home, skills, projects, contact }

// ignore: library_private_types_in_public_api
class PortfolioStore = _PortfolioStore with _$PortfolioStore;

abstract class _PortfolioStore with Store {
  @observable
  Section activeSection = Section.home;

  @observable
  bool isDarkMode = true;

  @computed
  bool get isLightMode => !isDarkMode;

  @action
  void setSection(Section section) => activeSection = section;

  @action
  void toggleTheme() => isDarkMode = !isDarkMode;
}
