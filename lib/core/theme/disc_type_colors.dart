import 'package:material_ui/material_ui.dart';

import '../../data/models/disc_type.dart';
import 'app_colors.dart';

extension DiscTypeColors on DiscType {
  Color get color => switch (this) {
    DiscType.d => AppColors.typeD,
    DiscType.i => AppColors.typeI,
    DiscType.s => AppColors.typeS,
    DiscType.c => AppColors.typeC,
  };

  Color get onColor => switch (this) {
    DiscType.d => AppColors.textOnPrimary,
    DiscType.i || DiscType.s || DiscType.c => AppColors.textPrimary,
  };
}
