import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:youtub_mvvm_mvc/res/color/colors.dart';
import 'package:youtub_mvvm_mvc/util/utils.dart';
import 'package:youtub_mvvm_mvc/view/dat_base_screen.dart';
import 'package:youtub_mvvm_mvc/view_model/login_contreller/login_controller.dart';

import '../export.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final loginMV = Get.put(LoginController());
  DateTime? selectedDateTime;
  TimeOfDay? selectedTimeOfDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: buildFloatingActionButton(context),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Form(
          key: _globalKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                validator: (value) {
                  if (value!.isEmpty) {
                    return Utils.snackBar(context, 'Input Email');
                  }
                  return null;
                },
                onFieldSubmitted: (value) {
                  Utils.fieldToNextPage(context, loginMV.emailFocusNode.value,
                      loginMV.passwordFocusNode.value);
                },
                controller: loginMV.emailController.value,
                focusNode: loginMV.emailFocusNode.value,
                decoration: const InputDecoration(
                  hintText: 'email',
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                focusNode: loginMV.passwordFocusNode.value,
                validator: (value) {
                  if (value!.isEmpty) {
                    return Utils.snackBar(context, 'Input Password');
                  }
                  return null;
                },
                controller: loginMV.passwordController.value,
                decoration: const InputDecoration(
                  hintText: 'password',
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onTapSubmitted,
                  child: const Text('Submitted'),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.08),
              ElevatedButton(
                onPressed: () async {
                  DateTime? datePicker = await showDatePicker(
                    initialDate: DateTime.now(),
                    context: context,
                    firstDate: DateTime(
                      DateTime.now().year,
                    ),
                    lastDate: DateTime(DateTime.now().year + 2),
                  );
                  if (kDebugMode) {
                    print(datePicker.runtimeType);
                  }
                  setState(
                    () {
                      if (datePicker == null) {
                        'No Data';
                      } else {
                        selectedDateTime = datePicker;
                      }
                    },
                  );
                },
                child: const Text('Time Picker'),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () async {
                  TimeOfDay? timeZone = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                    initialEntryMode: TimePickerEntryMode.dial,
                  );
                  if (kDebugMode) {
                    print(timeZone.runtimeType);
                  }
                  if (kDebugMode) {
                    print(timeZone);
                  }
                  setState(() {
                    selectedTimeOfDay = timeZone;
                  });
                },
                icon: const Icon(
                  Icons.data_exploration_outlined,
                ),
                label: const Text('Time'),
              ),
              const SizedBox(height: 16),
              Text(
                selectedDateTime == null
                    ? "কোনো ডেট সিলেক্ট করা হয়নি"
                    : "${selectedDateTime!.day}/${selectedDateTime!.month}/${selectedDateTime!.year}",
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 16),
              Text(selectedTimeOfDay == null
                  ? 'No Time Of Day'
                  : selectedTimeOfDay.toString()),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DatBaseScreen(
                        emailText:
                            loginMV.emailController.value.text,
                        passwordText:
                            loginMV.passwordController.value.text,
                      ),
                    ),
                  );
                },
                child: const FaIcon(
                  FontAwesomeIcons.chevronRight,
                  size: 40,
                  color: AppColors.BLUE,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  onTapSubmitted() {
    if (_globalKey.currentState!.validate()) {
      if (kDebugMode) {
        print('Click Submitted Button');
      }
    }
  }

  Widget buildFloatingActionButton(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
            child: const Text('SnackBar'),
            onPressed: () {
              Utils.snackBar(context, 'New');
            }),
        const SizedBox(height: 16),
        FloatingActionButton(onPressed: () {
          Utils.toastMassageCenter('throw InternetException()');
        }),
        const SizedBox(height: 16),
        FloatingActionButton(onPressed: () {
          Utils.toastMassage('throw RequestTimeOutException()');
        }),
      ],
    );
  }
}
