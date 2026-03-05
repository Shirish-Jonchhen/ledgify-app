import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';

class AppGradientOtpField extends StatefulWidget {
  final int numberOfFields;
  final double fieldWidth;
  final double fieldHeight;
  final double borderWidth;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final Gradient activeGradient;
  final Color inactiveColor;
  final Color activeFillColor;
  final Color inactiveFillColor;
  final void Function(String)? onCompleted;
  final void Function(String)? onChanged; // <-- added

  const AppGradientOtpField({
    Key? key,
    this.numberOfFields = 4,
    this.fieldWidth = 60,
    this.fieldHeight = 70,
    this.borderWidth = 2.5,
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    required this.activeGradient,
    this.inactiveColor = AppColors.borderLight,
    this.activeFillColor = const Color(0xffffffff),
    this.inactiveFillColor = const Color(0xffffffff),
    this.onCompleted,
    this.onChanged, // <-- added
  }) : super(key: key);

  @override
  State<AppGradientOtpField> createState() => _AppGradientOtpFieldState();
}

class _AppGradientOtpFieldState extends State<AppGradientOtpField> {
  late List<FocusNode> _focusNodes;
  late List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(widget.numberOfFields, (_) => FocusNode());
    _controllers = List.generate(
      widget.numberOfFields,
      (_) => TextEditingController(),
    );

    for (int i = 0; i < widget.numberOfFields; i++) {
      _focusNodes[i].addListener(() {
        setState(() {}); // Rebuild to update border when focus changes
      });
    }
  }

  @override
  void dispose() {
    for (var node in _focusNodes) node.dispose();
    for (var controller in _controllers) controller.dispose();
    super.dispose();
  }

  void _checkCompletion() {
    final code = _controllers.map((e) => e.text).join();
    widget.onChanged?.call(code); // <-- call onChanged on every change
    if (code.length == widget.numberOfFields && !code.contains(' ')) {
      widget.onCompleted?.call(code);
    }
  }

  Widget buildOtpBox(int index) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isFocused = _focusNodes[index].hasFocus;
    final borderRadius = BorderRadius.circular(16);

    return Container(
      width: widget.fieldWidth,
      height: widget.fieldHeight,
      padding: EdgeInsets.all(widget.borderWidth),
      decoration: BoxDecoration(
        gradient: isFocused ? widget.activeGradient : null,
        color: isFocused
            ? null
            : (isDark ? AppColors.darkBorder : widget.inactiveColor),
        borderRadius: borderRadius,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isFocused
              ? (isDark ? AppColors.darkSurfaceLight : widget.activeFillColor)
              : (isDark ? AppColors.darkSurface : widget.inactiveFillColor),
          borderRadius: borderRadius.subtract(BorderRadius.circular(2)),
        ),
        child: Center(
          child: RawKeyboardListener(
            focusNode: FocusNode(),
            onKey: (event) {
              if (event is RawKeyDownEvent &&
                  event.logicalKey == LogicalKeyboardKey.backspace) {
                if (_controllers[index].text.isEmpty && index > 0) {
                  FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
                  _controllers[index - 1].clear();
                  _checkCompletion();
                }
              }
            },
            child: TextField(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              maxLength: 1,
              style: AppStyles.text24PxSemiBold(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                counterText: '',
                border: InputBorder.none,
              ),
              onChanged: (value) {
                widget.onChanged?.call(_controllers.map((e) => e.text).join());
                if (value.isNotEmpty) {
                  if (index + 1 < widget.numberOfFields) {
                    FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
                  } else {
                    _focusNodes[index].unfocus();
                    _checkCompletion();
                  }
                }
              },
              onTap: () {
                _controllers[index].selection = TextSelection.fromPosition(
                  TextPosition(offset: _controllers[index].text.length),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: widget.crossAxisAlignment,
      children: [
        Row(
          mainAxisAlignment: widget.mainAxisAlignment,
          children: List.generate(widget.numberOfFields, buildOtpBox),
        ),
      ],
    );
  }
}
