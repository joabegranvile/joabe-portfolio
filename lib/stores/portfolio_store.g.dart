// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PortfolioStore on _PortfolioStore, Store {
  Computed<bool>? _$isLightModeComputed;

  @override
  bool get isLightMode => (_$isLightModeComputed ??= Computed<bool>(
    () => super.isLightMode,
    name: '_PortfolioStore.isLightMode',
  )).value;

  late final _$activeSectionAtom = Atom(
    name: '_PortfolioStore.activeSection',
    context: context,
  );

  @override
  Section get activeSection {
    _$activeSectionAtom.reportRead();
    return super.activeSection;
  }

  @override
  set activeSection(Section value) {
    _$activeSectionAtom.reportWrite(value, super.activeSection, () {
      super.activeSection = value;
    });
  }

  late final _$isDarkModeAtom = Atom(
    name: '_PortfolioStore.isDarkMode',
    context: context,
  );

  @override
  bool get isDarkMode {
    _$isDarkModeAtom.reportRead();
    return super.isDarkMode;
  }

  @override
  set isDarkMode(bool value) {
    _$isDarkModeAtom.reportWrite(value, super.isDarkMode, () {
      super.isDarkMode = value;
    });
  }

  late final _$_PortfolioStoreActionController = ActionController(
    name: '_PortfolioStore',
    context: context,
  );

  @override
  void setSection(Section section) {
    final _$actionInfo = _$_PortfolioStoreActionController.startAction(
      name: '_PortfolioStore.setSection',
    );
    try {
      return super.setSection(section);
    } finally {
      _$_PortfolioStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleTheme() {
    final _$actionInfo = _$_PortfolioStoreActionController.startAction(
      name: '_PortfolioStore.toggleTheme',
    );
    try {
      return super.toggleTheme();
    } finally {
      _$_PortfolioStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
activeSection: ${activeSection},
isDarkMode: ${isDarkMode},
isLightMode: ${isLightMode}
    ''';
  }
}
