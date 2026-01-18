import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:star_task/core/constants/custom_widgets.dart';
import 'package:star_task/features/login/logic/cubit/login_cubit.dart';
import 'package:star_task/features/login/logic/cubit/login_states.dart';
class LoginView extends StatelessWidget
{
  LoginView({super.key});
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context)
  {
    return BlocProvider(
      create: (BuildContext context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {},
        builder: (context, state)
        {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                      [
                        lottie(lottiePath: "assets/lottie/Login.json"),
                        const Text(
                          "LOGIN",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Fill Your Information To Login Now",
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                        const SizedBox(height: 25),
                        defaultTextFormField(
                          obscure: false,
                          keyboardType: TextInputType.name,
                          controller: nameController,
                          labelTextColor: Colors.black,
                          labelText: "User Name",
                          hintText: "Please Enter Your Name",
                          prefixIcon: Icons.person,
                          focusedBorderColor: Colors.black,
                          textFormFieldBorderRadius:
                          BorderRadius.circular(10),
                          validator: (value)
                          {
                            if (value!.isEmpty)
                            {
                              return "This Field Must Not Be Empty";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 15),
                        defaultTextFormField(
                          obscure: false,
                          keyboardType: TextInputType.emailAddress,
                          controller: emailController,
                          labelTextColor: Colors.black,
                          labelText: "User E-mail",
                          hintText: "Please Enter Your E-mail",
                          prefixIcon: Icons.email_outlined,
                          focusedBorderColor: Colors.black,
                          textFormFieldBorderRadius:
                          BorderRadius.circular(10),
                          validator: (value)
                          {
                            if (value!.isEmpty)
                            {
                              return "This Field Must Not Be Empty";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 15),
                        defaultTextFormField(
                          obscure: false,
                          keyboardType: TextInputType.phone,
                          controller: phoneController,
                          labelTextColor: Colors.black,
                          labelText: "Phone Number",
                          hintText: "Please Enter Your Phone Number",
                          prefixIcon: Icons.phone,
                          focusedBorderColor: Colors.black,
                          textFormFieldBorderRadius:
                          BorderRadius.circular(10),
                          validator: (value)
                          {
                            if (value!.isEmpty)
                            {
                              return "This Field Must Not Be Empty";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 15),
                        defaultTextFormField(
                          obscure: LoginCubit.get(context).isPassword,
                          keyboardType: TextInputType.visiblePassword,
                          controller: passwordController,
                          labelTextColor: Colors.black,
                          labelText: "Password",
                          hintText: "Please Enter Your Password",
                          prefixIcon: Icons.lock_outline,
                          suffixIcon:
                          LoginCubit.get(context).suffixIcon,
                          onSuffixPressed: ()
                          {
                            LoginCubit.get(context).changeIcon();
                          },
                          focusedBorderColor: Colors.black,
                          textFormFieldBorderRadius:
                          BorderRadius.circular(10),
                          validator: (value)
                          {
                            if (value!.isEmpty)
                            {
                              return "This Field Must Not Be Empty";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        defaultButton(
                          width: double.infinity,
                          containerColor: Colors.blue,
                          textColor: Colors.white,
                          buttonBorderRadius:
                          BorderRadius.circular(10),
                          buttonText: "Login Now",
                          textFontSize: 18,
                          textFontWeight: FontWeight.w900,
                          buttonValidation: ()
                          {
                            if (formKey.currentState!.validate())
                            {
                              if (kDebugMode)
                              {
                                print('Name:${nameController.text}');
                                print('E-mail:${emailController.text}');
                                print('Phone:${phoneController.text}');
                                print('Password:${passwordController.text}');
                              }
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}