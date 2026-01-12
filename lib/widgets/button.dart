import 'package:flutter/material.dart';

class AsyncButton extends StatefulWidget {
  final String text;
  final Future<void> Function()? onPressed;
  final double height;
  final double width;
  final double borderRadius;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final Widget? icon;
  final bool outlined;
  final Color borderColor;

  const AsyncButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 52,
    this.width = double.infinity,
    this.borderRadius = 12,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w600,
    this.icon,
    this.outlined = false,
    this.borderColor = Colors.blue,
  });

  @override
  State<AsyncButton> createState() => _AsyncButtonState();
}

class _AsyncButtonState extends State<AsyncButton> {
  bool isLoading = false;

  void _handlePressed() async {
    if (widget.onPressed == null || isLoading) return;
    setState(() => isLoading = true);
    try {
      await widget.onPressed!();
    } catch (e) {
      debugPrint('Button async error: $e');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: ElevatedButton(
        onPressed: isLoading ? null : _handlePressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              widget.outlined ? Colors.transparent : widget.backgroundColor,
          elevation: widget.outlined ? 0 : 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            side:
                widget.outlined
                    ? BorderSide(color: widget.borderColor)
                    : BorderSide.none,
          ),
        ),
        child:
            isLoading
                ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                : widget.icon != null
                ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    widget.icon!,
                    const SizedBox(width: 8),
                    Text(
                      widget.text,
                      style: TextStyle(
                        color:
                            widget.outlined
                                ? widget.borderColor
                                : widget.textColor,
                        fontSize: widget.fontSize,
                        fontWeight: widget.fontWeight,
                      ),
                    ),
                  ],
                )
                : Text(
                  widget.text,
                  style: TextStyle(
                    color:
                        widget.outlined ? widget.borderColor : widget.textColor,
                    fontSize: widget.fontSize,
                    fontWeight: widget.fontWeight,
                  ),
                ),
      ),
    );
  }
}
