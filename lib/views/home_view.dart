import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:walletscreen/utils/app_assets.dart';
import 'package:walletscreen/utils/app_color.dart';
import 'package:walletscreen/utils/app_styles.dart';
import 'package:walletscreen/widgets/card_item_widget.dart';
import 'package:walletscreen/widgets/custom_scan_card.dart';
import 'package:walletscreen/widgets/toggle_switch.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool showCards = true;
  int _selectedIndex = 2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                    ),
                    Center(
                      child: Text(
                        "Wallet",
                        style: AppStyles.praimaryHeadLineStyle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                CardItemWidget(hight: 194, width: 330),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _infoCard(
                          title: "Income",
                          value: "\$ 5,455.21",
                          color: AppColor.secondaryColor,
                          arrow: Icons.arrow_upward,
                          arrowColor: Colors.white,
                        ),
                        const SizedBox(height: 12),
                        _infoCard(
                          title: "Expenses",

                          value: "\$ 8,002.55",
                          color: const Color(0xfffde2e2),
                          arrow: Icons.arrow_downward,
                          arrowColor: Colors.redAccent,
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: 150,
                        width: 152,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 18,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xff122a59),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Digital Wallet\nBalance",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "\$ 16,543.32",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  "Withdraw now",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white70,
                                  size: 14,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Text(
                  "Analytics",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColor.praimaryColor,
                  ),
                ),
                const SizedBox(height: 19),
                ToggleSwitch(),
                const SizedBox(height: 78),
                CustomScanCard(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppAssets.secondIcon, width: 18, height: 18),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppAssets.thirdIcon, width: 18, height: 18),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppAssets.forthIcon, width: 18, height: 18),
            label: '',
          ),
        ],
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required String value,
    required Color color,
    required IconData arrow,
    required Color arrowColor,
  }) {
    return Container(
      width: 135,
      height: 70,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(arrow, color: arrowColor, size: 24),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
