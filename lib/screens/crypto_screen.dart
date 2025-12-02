import 'package:crypto_app/colors/app_colors.dart';
import 'package:crypto_app/screens/portfolio_screen.dart';
import 'package:flutter/material.dart';
import 'package:crypto_app/data/crypto.dart';
import 'package:flutter_svg/svg.dart';
import 'package:crypto_app/data/icon.dart';

class CryptoScreen extends StatefulWidget {
  const CryptoScreen({super.key});

  @override
  State<CryptoScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<CryptoScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  children: [
                    Container(
                      height: 146,
                      width: double.infinity,
                      color: AppColors.kPrimary,
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Welcome Agilan",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Make your first Investment today",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                          SizedBox(height: 20),
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: AppColors.white,
                            ),
                            onPressed: () {},
                            child: Text(
                              "Invest Today",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.kPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 5,
                      child: SvgPicture.asset(
                        "assets/icons/123.svg",
                        height: 140,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.only(left: 16),
              child: Text(
                "Trending Coins",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: cryptoData.length,
              itemBuilder: (context, index) {
                final data = cryptoData[index];
                final bool isPositive = data['change'].contains('+');

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 4,
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      leading: CircleAvatar(
                        backgroundColor: AppColors.white,
                        child: Image.asset(data['icon'], height: 30, width: 30),
                      ),
                      title: Text(
                        data['name'],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        data['symbol'],
                        style: TextStyle(fontSize: 12),
                      ),
                      trailing: SizedBox(
                        width: 200,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 1, right: 120),
                              child: Image.asset(
                                isPositive
                                    ? 'assets/icons/green.png'
                                    : 'assets/icons/red.png',
                                width: 50,
                                height: 20,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text(
                              data['price'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              data['change'],
                              style: TextStyle(
                                color:
                                    isPositive
                                        ? AppColors.green
                                        : AppColors.red,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.kPrimary,
        unselectedItemColor: AppColors.lightGrey,
        showUnselectedLabels: true,

        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PortfolioScreen()),
            );
          } else {
            setState(() => _currentIndex = index);
          }
        },

        items: List.generate(icons.length, (index) {
          final isSelected = _currentIndex == index;
          return BottomNavigationBarItem(
            icon: SvgPicture.asset(
              icons[index],
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                isSelected ? AppColors.kPrimary : AppColors.lightGrey,
                BlendMode.srcIn,
              ),
            ),
            label: labels[index],
          );
        }),
      ),
    );
  }
}
