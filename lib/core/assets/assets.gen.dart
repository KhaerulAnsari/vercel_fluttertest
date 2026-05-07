// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/add_shop.svg
  SvgGenImage get addShop => const SvgGenImage('assets/icons/add_shop.svg');

  /// File path: assets/icons/ic_dialog_delete.svg
  SvgGenImage get icDialogDelete =>
      const SvgGenImage('assets/icons/ic_dialog_delete.svg');

  /// File path: assets/icons/ic_dialog_error.svg
  SvgGenImage get icDialogError =>
      const SvgGenImage('assets/icons/ic_dialog_error.svg');

  /// File path: assets/icons/ic_dialog_information.svg
  SvgGenImage get icDialogInformation =>
      const SvgGenImage('assets/icons/ic_dialog_information.svg');

  /// File path: assets/icons/ic_dialog_logout.svg
  SvgGenImage get icDialogLogout =>
      const SvgGenImage('assets/icons/ic_dialog_logout.svg');

  /// File path: assets/icons/ic_dialog_succcess.svg
  SvgGenImage get icDialogSucccess =>
      const SvgGenImage('assets/icons/ic_dialog_succcess.svg');

  /// File path: assets/icons/ic_error_load.svg
  SvgGenImage get icErrorLoad =>
      const SvgGenImage('assets/icons/ic_error_load.svg');

  /// File path: assets/icons/ic_google.png
  AssetGenImage get icGoogle =>
      const AssetGenImage('assets/icons/ic_google.png');

  /// File path: assets/icons/ic_login.png
  AssetGenImage get icLogin => const AssetGenImage('assets/icons/ic_login.png');

  /// File path: assets/icons/ic_register.png
  AssetGenImage get icRegister =>
      const AssetGenImage('assets/icons/ic_register.png');

  /// File path: assets/icons/ic_setting_lock.png
  AssetGenImage get icSettingLock =>
      const AssetGenImage('assets/icons/ic_setting_lock.png');

  /// File path: assets/icons/ic_setting_logout.png
  AssetGenImage get icSettingLogout =>
      const AssetGenImage('assets/icons/ic_setting_logout.png');

  /// File path: assets/icons/ic_setting_management.png
  AssetGenImage get icSettingManagement =>
      const AssetGenImage('assets/icons/ic_setting_management.png');

  /// File path: assets/icons/ic_setting_printer.png
  AssetGenImage get icSettingPrinter =>
      const AssetGenImage('assets/icons/ic_setting_printer.png');

  /// File path: assets/icons/ic_setting_shop.png
  AssetGenImage get icSettingShop =>
      const AssetGenImage('assets/icons/ic_setting_shop.png');

  /// File path: assets/icons/no_shop.svg
  SvgGenImage get noShop => const SvgGenImage('assets/icons/no_shop.svg');

  /// List of all assets
  List<dynamic> get values => [
    addShop,
    icDialogDelete,
    icDialogError,
    icDialogInformation,
    icDialogLogout,
    icDialogSucccess,
    icErrorLoad,
    icGoogle,
    icLogin,
    icRegister,
    icSettingLock,
    icSettingLogout,
    icSettingManagement,
    icSettingPrinter,
    icSettingShop,
    noShop,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/error.png
  AssetGenImage get error => const AssetGenImage('assets/images/error.png');

  /// File path: assets/images/onboarding1.png
  AssetGenImage get onboarding1 =>
      const AssetGenImage('assets/images/onboarding1.png');

  /// File path: assets/images/onboarding2.png
  AssetGenImage get onboarding2 =>
      const AssetGenImage('assets/images/onboarding2.png');

  /// File path: assets/images/onboarding3.png
  AssetGenImage get onboarding3 =>
      const AssetGenImage('assets/images/onboarding3.png');

  /// File path: assets/images/success.png
  AssetGenImage get success => const AssetGenImage('assets/images/success.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    error,
    onboarding1,
    onboarding2,
    onboarding3,
    success,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
