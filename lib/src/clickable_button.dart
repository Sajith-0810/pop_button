import 'package:flutter/material.dart';

class PopButton extends StatefulWidget {
  final void Function() onPressed;
  final double height;
  final double? width;
  final double shadowHeight;
  final Color? shadowColor;
  final double buttonRadius;
  final Widget? child;
  final IconData? icon;
  final Color buttonColor;
  final bool isDisabled;
  final Color disabledButtonColor;
  final bool isLoading;
  final Color iconColor;
  final double iconSize;
  final String? text;
  final TextStyle textStyle;
  final Color loadingColor;

  const PopButton({
    super.key,
    required this.onPressed,
    this.shadowHeight = 5,
    this.shadowColor,
    this.height = 50,
    this.width,
    this.icon,
    this.buttonRadius = 15,
    this.child,
    this.buttonColor = Colors.deepPurpleAccent,
    this.isDisabled = false,
    this.disabledButtonColor = const Color(0xffbdbdbd),
    this.isLoading = false,
    this.iconColor = Colors.white,
    this.iconSize = 26,
    this.text,
    this.textStyle = const TextStyle(
      fontSize: 17,
      color: Colors.white,
      letterSpacing: 1,
      fontWeight: FontWeight.bold,
    ),
    this.loadingColor = Colors.white,
  });

  @override
  State<PopButton> createState() => _PopButtonState();
}

class _PopButtonState extends State<PopButton> {
  double? _position;

  @override
  void initState() {
    _position = widget.shadowHeight;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final double totalHeight = widget.height - widget.shadowHeight;

    return MouseRegion(
      cursor: widget.isDisabled
          ? SystemMouseCursors.forbidden
          : widget.isLoading
              ? SystemMouseCursors.wait
              : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.isDisabled || widget.isLoading ? null : widget.onPressed,
        onTapUp: widget.isDisabled || widget.isLoading
            ? null
            : (_) => setState(() => _position = widget.shadowHeight),
        onTapDown: widget.isDisabled || widget.isLoading
            ? null
            : (_) => setState(() => _position = 0),
        onTapCancel: widget.isDisabled || widget.isLoading
            ? null
            : () => setState(() => _position = widget.shadowHeight),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double width = widget.width ?? constraints.maxWidth;
            return Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(widget.buttonRadius),
              child: SizedBox(
                height: totalHeight + widget.shadowHeight,
                width: width,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Shadow
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: totalHeight,
                        decoration: BoxDecoration(
                          color: widget.shadowColor ??
                              HSLColor.fromColor(
                                widget.buttonColor,
                              ).withLightness(0.35).toColor(),
                          borderRadius: BorderRadius.circular(
                            widget.buttonRadius,
                          ),
                        ),
                      ),
                    ),
                    // Main button
                    AnimatedPositioned(
                      curve: Curves.easeIn,
                      bottom:
                          widget.isDisabled || widget.isLoading ? 0 : _position,
                      duration: const Duration(milliseconds: 70),
                      left: 0,
                      right: 0,
                      child: Container(
                        height: totalHeight,
                        decoration: BoxDecoration(
                          color: widget.isDisabled
                              ? widget.disabledButtonColor
                              : widget.buttonColor,
                          borderRadius: BorderRadius.circular(
                            widget.buttonRadius,
                          ),
                        ),
                        child: widget.isLoading
                            ? Center(
                                child: SizedBox(
                                  height: totalHeight - 18,
                                  width: totalHeight - 18,
                                  child: CircularProgressIndicator(
                                    color: widget.loadingColor,
                                    strokeCap: StrokeCap.round,
                                  ),
                                ),
                              )
                            : Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (widget.icon != null)
                                      Icon(
                                        widget.icon,
                                        color: widget.iconColor,
                                        size: widget.iconSize,
                                      ),
                                    if ((widget.icon != null &&
                                        (widget.child != null ||
                                            widget.text != null)))
                                      const SizedBox(width: 12),
                                    if (widget.child != null) widget.child!,
                                    if (widget.text != null)
                                      Text(
                                        widget.text!,
                                        style: widget.textStyle,
                                      ),
                                  ],
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
