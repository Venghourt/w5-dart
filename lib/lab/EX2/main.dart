import 'package:flutter/material.dart';

enum ButtonType { primary, secondary, disable }

enum IconPosition { right, left }

Color getColor({required ButtonType button}) {
  if (button == ButtonType.primary) {
    return Colors.blue;
  } else if (button == ButtonType.secondary) {
    return const Color(0xFF4caf50);
  } else {
    return const Color(0xFFe3dce4);
  }
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFFfef7ff),
        appBar: AppBar(title: Text('Custom buttons')),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              CustomButton(buttonLabel: 'Submit', iconData: Icons.check),
              CustomButton(
                buttonLabel: 'Time',
                iconData: Icons.watch_later_outlined,
                iconPosition: IconPosition.right,
                buttonType: ButtonType.secondary,
              ),
              CustomButton(
                buttonLabel: 'Account',
                iconData: Icons.account_tree,
                iconPosition: IconPosition.right,
                buttonType: ButtonType.disable,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String buttonLabel;
  final IconData iconData;
  final IconPosition iconPosition;
  final ButtonType buttonType;
  const CustomButton({
    super.key,
    required this.buttonLabel,
    required this.iconData,
    this.iconPosition = IconPosition.left,
    this.buttonType = ButtonType.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(10, 15, 10, 15),
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: getColor(button: buttonType),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPosition == IconPosition.left) ...[
              Icon(iconData, color: const Color(0xFF5661b8), size: 30),
              SizedBox(width: 20),
              Text(
                buttonLabel,
                style: TextStyle(
                  fontSize: 30,
                  color: const Color(0xFF5661b8),
                  fontWeight: FontWeight.normal,
                  decoration: TextDecoration.none,
                ),
              ),
            ] else if ((iconPosition == IconPosition.left ||
                    iconPosition == IconPosition.right) &&
                buttonType == ButtonType.disable) ...[
              Icon(iconData, color: const Color(0xFF989299), size: 30),
              SizedBox(width: 20),
              Text(
                buttonLabel,
                style: TextStyle(
                  fontSize: 30,
                  color: const Color(0xFF989299),
                  fontWeight: FontWeight.normal,
                  decoration: TextDecoration.none,
                ),
              ),
            ] else ...[
              Text(
                buttonLabel,
                style: TextStyle(
                  fontSize: 30,
                  color: const Color(0xFF5661b8),
                  fontWeight: FontWeight.normal,
                  decoration: TextDecoration.none,
                ),
              ),
              SizedBox(width: 20),
              Icon(iconData, color: const Color(0xFF5661b8), size: 30),
            ],
          ],
        ),
      ),
    );
  }
}
