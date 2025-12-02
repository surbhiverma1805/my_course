import 'package:my_course/exports/exports.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.suffix,
    this.prefix,
    this.keyboardType,
    this.obscureText,
    this.validator,
    this.readOnly,
    this.onTap,
    this.onChanged,
    this.onComplete,
    this.onTapOutside,
    this.style,
    this.border,
    this.textAlign = TextAlign.start,
    this.initialValue,
    this.maxLines,
    this.minLines,
    this.textInputAction,
    this.focusNode,
    this.errorBorderColor,
    this.autofocus = false,
    this.inputFormatters,
    this.hintStyle,
    this.padding,
    this.textCapitalization = TextCapitalization.none,
    this.autoValidateMode,
    this.maxLength,
    this.height,
    this.isDense,
    this.contentPadding,
    this.filled = false,
  });

  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final Widget? suffix;
  final Widget? prefix;
  final TextInputType? keyboardType;
  final bool? obscureText;
  final String? Function(String?)? validator;
  final bool? readOnly;
  final void Function()? onTap;
  final void Function(String)? onChanged;
  final void Function()? onComplete;
  final void Function(PointerDownEvent event)? onTapOutside;
  final TextStyle? style;
  final InputBorder? border;
  final TextAlign textAlign;
  final String? initialValue;
  final int? maxLines;
  final int? minLines;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final Color? errorBorderColor;
  final bool autofocus;
  final List<TextInputFormatter>? inputFormatters;

  final TextStyle? hintStyle;
  final EdgeInsetsGeometry? padding;
  final TextCapitalization? textCapitalization;
  final AutovalidateMode? autoValidateMode;
  final int? maxLength;
  final int? height;
  final bool? isDense;
  final EdgeInsetsGeometry? contentPadding;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textCapitalization: textCapitalization!,
      inputFormatters: inputFormatters,
      focusNode: focusNode,
      autofocus: autofocus,
      readOnly: readOnly ?? false,
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      maxLines: maxLines ?? 1,
      minLines: minLines,
      obscureText: obscureText ?? false,
      autovalidateMode: autoValidateMode,
      maxLength: maxLength,
      cursorColor: AppColors.appDarkPurpleColor,
      style:
          style ??
          Theme.of(
            context,
          ).textTheme.titleSmall!.copyWith(color: Colors.black, fontSize: 15),
      decoration: InputDecoration(
        filled: filled,
        fillColor: AppColors.color1.withValues(alpha: 0.2),
        isDense: isDense ?? false,
        //prefix: prefix,
        prefixIcon: prefix,
        suffixIcon: suffix,
        contentPadding: contentPadding ?? const EdgeInsets.all(15),
        labelText: labelText,
        labelStyle: const TextStyle(
          color: AppColors.appDarkPurpleColor,
          fontSize: 12,
        ),
        // floatingLabelBehavior: FloatingLabelBehavior.always,
        // floatingLabelStyle: const TextStyle(
        //   //color: AppColors.themeYellowColor,
        //   fontSize: 14,
        // ),
        hintText: hintText,
        hintStyle:
            hintStyle ?? const TextStyle(color: Colors.black54, fontSize: 13),
        errorStyle: const TextStyle(color: AppColors.redColor, fontSize: 12),
        border:
            border ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.appDarkPurpleColor),
            ),
        disabledBorder:
            border ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.appDarkPurpleColor),
            ),
        enabledBorder:
            border ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.appDarkPurpleColor),
            ),
        focusedBorder:
            border ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.appDarkPurpleColor),
            ),
        errorBorder:
            border ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.redColor),
            ),
      ),
      onTap: onTap,
      validator: validator,
      onEditingComplete: onComplete,
      onChanged: onChanged,
      textAlign: textAlign,
      onTapOutside:
          onTapOutside ??
          (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
    );
  }
}
