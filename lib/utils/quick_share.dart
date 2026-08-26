import 'dart:ui' show VoidCallback;

import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/share_utils.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/utils.dart';

class QuickShare {
  const QuickShare(this.url);

  final String url;

  bool get enabled =>
      PlatformUtils.isMobile && Pref.enableDynamicShareQuickCopy;

  VoidCallback get onTap =>
      enabled ? () => Utils.copyText(url) : () => ShareUtils.shareText(url);

  VoidCallback? get onLongPress =>
      enabled ? () => ShareUtils.shareText(url) : null;
}
