import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class WaveBackground extends StatelessWidget {
  final Widget child; // le contenu de l'écran, affiché par-dessus les vagues

  const WaveBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: -100,
          bottom: -80,
          child: _oval(
            380,
            230,
            AppColors.waveBlue.withValues(
              alpha: Theme.of(context).brightness == Brightness.dark
                  ? 0.12
                  : 0.7,
            ),
          ),
        ),
        Positioned(
          right: -120,
          bottom: -100,
          child: _oval(
            400,
            250,
            AppColors.waveLilac.withValues(
              alpha: Theme.of(context).brightness == Brightness.dark
                  ? 0.10
                  : 0.6,
            ),
          ),
        ),

        child,
      ],
    );
  }

  Widget _oval(double width, double height, Color color) {
    return Container(
      width: width,
      height: height,
      decoration: ShapeDecoration(color: color, shape: const OvalBorder()),
    );
  }
}
