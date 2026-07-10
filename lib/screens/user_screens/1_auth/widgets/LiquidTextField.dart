import 'dart:ui';

import 'package:flutter/material.dart';

class IOSLiquidTextField extends StatelessWidget {
  const IOSLiquidTextField({
    super.key,
    this.hintText = "Search destinations...",
    this.controller,
    this.prefixIcon = Icons.search,
    this.obscureText = false,
  });

  final String hintText;
  final TextEditingController? controller;
  final IconData prefixIcon;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
        child: Container(
          height: 62,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),

            // Glass Background
            color: Colors.white.withValues(alpha: .18),

            // Glass Gradient
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: .30),
                Colors.white.withValues(alpha: .20),
                Colors.white.withValues(alpha: .12),
              ],
            ),

            // Border
            border: Border.all(
              color: Colors.white.withValues(alpha: .30),
              width: 1,
            ),

            // Soft Shadow
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .08),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
            ],
          ),

          child: Stack(
            children: [
              /// Top Highlight
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 18,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(26),
                    ),
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withValues(alpha: .20),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              TextField(
                controller: controller,
                obscureText: obscureText,
                cursorColor: Colors.white,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),

                decoration: InputDecoration(
                  border: InputBorder.none,

                  hintText: hintText,

                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: .75),
                    fontSize: 16,
                  ),

                  prefixIcon: Icon(
                    prefixIcon,
                    size: 22,
                    color: Colors.white.withValues(alpha: .9),
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 19,
                    horizontal: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
