import 'package:still_getting/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SelectGymScreen extends StatefulWidget {
  // TODO: Later, send a Gym Object(with ID, name, hours) instead of just a name
  final String homeGym;
  final String currentGym;

  const SelectGymScreen({
    super.key,
    required this.homeGym,
    required this.currentGym,
  });

  @override
  State<SelectGymScreen> createState() => _SelectGymScreenState();
}

class _SelectGymScreenState extends State<SelectGymScreen> {
  // TODO: UNDER THIS LIST IS WHERE TO ADD NEW BRANCHES OF THE GYM IN FUTURE
  List<String> allGyms = [
    "Shapz Fitness Arena Eket",
    "Shapz Fitness Arena Ghana",
    "Shapz Fitness Arena Abuja",
    // TODO: Add new gym branches here when they open (e.g Uyo)
    // TODO: Later, load gyms from database ( Firebase) instead of typing them.
  ];

  late String homeGym;
  late String selectedGym;
  String searchText = "";

  @override
  void initState() {
    super.initState();
    homeGym = widget.homeGym;
    selectedGym = widget.currentGym;
  }

  Widget gymRow(String name) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: TextStyle(fontSize: 17, color: Colors.white),
            ),
          ),
          Checkbox(
            value: selectedGym == name,
            activeColor: AppColors.accent,
            checkColor: Colors.white,
            side: BorderSide(color: AppColors.textSoft, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            onChanged: (ticked) {
              setState(() {
                selectedGym = name;
              });
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<String> filteredGyms = allGyms
        .where((gym) => gym != homeGym)
        .where((gym) => gym.toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.bgTop,
        body: Column(
          children: [
            // ===== DARK HEADER =====
            Container(
              width: double.infinity,
              color: AppColors.bgTop,
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 12, 20, 24),
                  child: Column(
                    children: [
                      // X BUTTON ON THE RIGHT HAND SIDE OF SCREEN
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(Icons.close, color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      // TITLE FOR SELECTION OF THE GYM BRANCH
                      Text(
                        "Your selected gym",
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 24),
                      // SEARCH BOX FOR ALL THE GYM BRANCHES
                      TextField(
                        onChanged: (value) {
                          setState(() {
                            searchText = value;
                          });
                        },
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.card,
                          hintText: "Enter gym name",
                          hintStyle: TextStyle(color: Colors.white70),
                          prefixIcon: Icon(Icons.search, color: Colors.white),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.cardBorder),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.accent),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // ===== GYM LIST ROW=====
            Expanded(
              child: ListView(
                children: [
                  // INFO TEXT
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      "Changing your selected gym will update the Plan Your Visit and Gym Information tiles.",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSoft,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Divider(
                    height: 1,
                    indent: 20,
                    endIndent: 20,
                    color: AppColors.cardBorder,
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, 30, 20, 10),
                    child: Text(
                      "Your Home Gym",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  Divider(height: 1, color: AppColors.cardBorder),
                  gymRow(homeGym),
                  // YOUR HOME GYMS.
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, 40, 20, 14),
                    child: Text(
                      "All Gyms",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  Divider(height: 1, color: AppColors.cardBorder),
                  for (String gym in filteredGyms) gymRow(gym),
                ],
              ),
            ),
            //==== BOTTOM BUTTONS =====
            Container(
              color: AppColors.bgBottom,
              padding: EdgeInsets.fromLTRB(20, 15, 20, 30),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          selectedGym = homeGym;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        shape: StadiumBorder(),
                        side: BorderSide(color: AppColors.cardBorder),
                        padding: EdgeInsets.symmetric(vertical: 18),
                      ),
                      child: Text(
                        "Reset",
                        style: TextStyle(fontSize: 18, color: Colors.white70),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context, selectedGym),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 18),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: LinearGradient(
                            colors: [AppColors.accent, AppColors.barSoft],
                          ),
                        ),
                        child: Text(
                          "Confirm",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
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
