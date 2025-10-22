import 'package:flutter/material.dart';
import 'package:walletscreen/utils/app_color.dart';

class ToggleSwitch extends StatefulWidget {
  const ToggleSwitch({super.key});

  @override
  State<ToggleSwitch> createState() => _ToggleSwitchState();
}

class _ToggleSwitchState extends State<ToggleSwitch> {
  bool showCards = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 315,
        height: 43,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment: showCards
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Container(
                width: 120,
                height: 36,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: const Color(0xfff77373),
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => setState(() => showCards = false),
                  child: Container(
                    width: 125,
                    alignment: Alignment.center,
                    child: Text(
                      "Bank accounts",
                      style: TextStyle(
                        color: showCards
                            ? AppColor.praimaryColor
                            : Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => showCards = true),
                  child: Container(
                    width: 125,
                    alignment: Alignment.center,
                    child: Text(
                      "Cards",
                      style: TextStyle(
                        color: showCards
                            ? Colors.white
                            : AppColor.praimaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
