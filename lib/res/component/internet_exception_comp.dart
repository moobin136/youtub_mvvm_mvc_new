import 'package:youtub_mvvm_mvc/export.dart';

class InternetExceptionComp extends StatelessWidget {
  final VoidCallback onTap;

  const InternetExceptionComp({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    print(height * 0.15);
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: height * 0.15),
              const Icon(
                Icons.cloud_off_outlined,
                color: Colors.red,
                size: 35,
              ),
              const Padding(
                padding: EdgeInsets.only(top: 30.0),
                child: Text('No Internet'),
              ),
              SizedBox(height: height * 0.08),
              Container(
                decoration: BoxDecoration(
                    color: Colors.blue, borderRadius: BorderRadius.circular(16)),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.0, vertical: 8),
                  child: Text(
                    'Retry',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
