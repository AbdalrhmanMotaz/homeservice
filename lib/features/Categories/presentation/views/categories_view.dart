import 'package:flutter/material.dart';
import 'package:homeservice/features/Categories/Ac_Repair/presentation/view/appliance_repair.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xffeaeaea)),
      body: Container(
        color: Color(0xffeaeaea),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            child: Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      "ALL CATEGORIES",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  GridView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ApplianceRepair(),
                            ),
                          );
                        },
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xffffbc99),
                              ),
                              child: Image.asset("icons/aircondation.png"),
                            ),
                            SizedBox(height: 10),
                            Text("AC Repair", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xffcabdff),
                              ),
                              child: Image.asset("icons/beauty.png"),
                            ),
                            SizedBox(height: 10),
                            Text("Beauty", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xffb1e5fc),
                              ),
                              child: Image.asset("icons/aplication.png"),
                            ),
                            SizedBox(height: 10),
                            Text("Aplication", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xffb5ebcd),
                              ),
                              child: Image.asset("icons/painting.png"),
                            ),
                            SizedBox(height: 10),
                            Text("painting", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xffffd88d),
                              ),
                              child: Image.asset("icons/cleaning.png"),
                            ),
                            SizedBox(height: 10),
                            Text("Cleaning", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xffcbeba4),
                              ),
                              child: Image.asset("icons/plumbing.png"),
                            ),
                            SizedBox(height: 10),
                            Text("Plumbing", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xfffb9b9b),
                              ),
                              child: Image.asset("icons/electric.png"),
                            ),
                            SizedBox(height: 10),
                            Text("Electronics", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xfff8b0ed),
                              ),
                              child: Image.asset("icons/shifting.png"),
                            ),
                            SizedBox(height: 10),
                            Text("Shifting", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: const Color(0xffafc6ff),
                              ),
                              child: Image.asset("icons/menssalone.png"),
                            ),
                            SizedBox(height: 10),
                            Text("Men's Salon", style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
