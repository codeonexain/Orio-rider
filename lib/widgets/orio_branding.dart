import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrioBranding extends StatelessWidget {
  const OrioBranding({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/Frame.svg',
      height: 25,
      colorFilter: const ColorFilter.mode(
        Color(0xFF007AFF),
        BlendMode.srcIn,
      ),
    );
  }
} 