import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:youtub_mvvm_mvc/export.dart';

// ignore: must_be_immutable
class DatBaseScreen extends StatelessWidget {
  DatBaseScreen({
    super.key,
    required this.emailText,
    required this.passwordText,
  });

  String emailText;
  String passwordText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  Text(
                    emailText,
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    textAlign: TextAlign.start,
                    passwordText,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const FaIcon(
                FontAwesomeIcons.chevronLeft,
              ),
            ),
            Expanded(
              child: ListWheelScrollView(
                perspective: 0.008,
                // চাকার মতো কার্ভ (Curve) সুন্দর করার জন্য (ঐচ্ছিক)
                diameterRatio: 1.9,
                physics: BouncingScrollPhysics(),
                // চাকার ব্যাস (ঐচ্ছিক)
                useMagnifier: true,
                // মাঝখানের আইটেমটি বড় দেখাবে
                magnification: 1.8,
                // কতটুকু বড় দেখাবে তার রেশিও
                itemExtent: 68.0,
                // এখানে অবশ্যই double সংখ্যা দিতে হবে (যেমন: ৬০ পিক্সেল)
                children: [
                  // আপনি চাইলে লুপ চালিয়ে বা ম্যানুয়ালি কন্টেইনার দিতে পারেন
                  Container(
                    width: double.infinity,
                    color: Colors.blueGrey,
                    child: const Center(
                      child: Text(
                        'Item 1',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal,
                    child: const Center(
                      child: Text(
                        'Item 2',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.indigo,
                    child: const Center(
                      child: Text(
                        'Item 3',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
