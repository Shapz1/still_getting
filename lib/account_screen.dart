import 'package:still_getting/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:still_getting/inbox_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  // MEMBER, SUPPORT
  Widget sectionTitle(String title) {
    return Container(
      width: double.infinity,
      color: AppColors.cardBorder,
      padding: EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.textSoft,
        ),
      ),
    );
  }

  // ONE ROW WITH AN ARROW
  Widget accountRow(String title, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.only(left: 20),
        padding: EdgeInsets.fromLTRB(0, 20, 20, 20),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(fontSize: 17, color: Colors.white),
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.textSoft),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.bgTop,
        body: Column(
          children: [
            // DARK HEADER
            Container(
              width: double.infinity,
              color: AppColors.bgTop,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text(
                      "Account",
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // THE LIST
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // PROFILE
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, 30, 20, 30),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Shedrach Udo",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "member@shapzfitness.com",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.textSoft,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right, color: AppColors.textSoft),
                      ],
                    ),
                  ),
                  sectionTitle("Membership"),
                  accountRow("Your Gym Membership"),
                  accountRow("Member Benefits"),
                  sectionTitle("Support"),
                  accountRow(
                    "Inbox",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => InboxScreen()),
                      );
                    },
                  ),
                  accountRow("Help Centre"),
                  accountRow("Settings"),
                  // SIGN OUT
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: AppColors.card,
                          titleTextStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          contentTextStyle: TextStyle(
                            color: AppColors.textSoft,
                            fontSize: 15,
                          ),
                          title: Text("Sign out?"),
                          content: Text("Are you sure you want to sign out?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                "Cancel",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                // TODO: SIGN THE MEMBER OUT (FIREBASE)
                              },
                              child: Text(
                                "Sign out",
                                style: TextStyle(color: Colors.red.shade300),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20, 24, 20, 24),
                      child: Text(
                        "Sign out",
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.red.shade300,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
