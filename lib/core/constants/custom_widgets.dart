import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
Widget defaultTextFormField({
  required bool obscure,
  void Function(String)? onFieldSubmitted,
  void Function(String)? onChanged,
  String? Function(String?)? validator,
  required TextInputType keyboardType,
  required TextEditingController controller,
  required Color labelTextColor,
  required String labelText,
  required String hintText,
  required IconData prefixIcon,
  IconData? suffixIcon,
  VoidCallback? onSuffixPressed,
  required Color focusedBorderColor,
  required BorderRadius textFormFieldBorderRadius,
})=>TextFormField(
  cursorColor:Colors.black,
  obscureText:obscure,
  onFieldSubmitted:onFieldSubmitted,
  onChanged:onChanged,
  keyboardType:keyboardType,
  validator:validator,
  controller:controller,
  decoration:InputDecoration(
    labelStyle:TextStyle(color:labelTextColor),
    focusedBorder: OutlineInputBorder(
        borderSide:BorderSide(
            color:focusedBorderColor
        )
    ),
    labelText:labelText,
    hintText:hintText,
    prefixIcon:Icon(prefixIcon),
    suffixIcon: suffixIcon != null
        ? IconButton(
      onPressed: onSuffixPressed,
      icon: Icon(suffixIcon),
    )
        : null,
    border:OutlineInputBorder(
        borderRadius:textFormFieldBorderRadius,
    ),
  ),
);
Widget defaultButton({
  required double width,
  required Color containerColor,
  required Color textColor,
  required BorderRadius buttonBorderRadius,
  required String buttonText,
  required double textFontSize,
  required FontWeight textFontWeight,
  required VoidCallback buttonValidation,
})=>Container(
    width:width,
    decoration:BoxDecoration(
        color:containerColor,
        borderRadius:buttonBorderRadius
    ),
    child: MaterialButton(onPressed:buttonValidation, child:Text(buttonText,style:TextStyle(color:textColor,fontSize:textFontSize, fontWeight:textFontWeight),)));
Widget lottie({
  required String lottiePath,
})=>Lottie.asset(lottiePath);