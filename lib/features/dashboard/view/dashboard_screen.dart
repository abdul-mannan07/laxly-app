import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laxly_app/core/Const/app_colors.dart';
import 'package:laxly_app/features/dashboard/controller/dashboard_controller.dart';

class DashBoardScreen extends StatelessWidget {
  DashBoardScreen({super.key});
  final DashboardController controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start, // <-- set to start
            children: [
              Container(
                height: 130,
                decoration: BoxDecoration(
                  color: Colors.black, // Example background color
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(
                      16.0,
                    ), // Rounded bottom-left corner
                    bottomRight: Radius.circular(20.0),
                  ), // Rounded bottom-right corner
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 20.0, left: 8, right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.currentUser.value?.name ?? "Guest",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.lightGray,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                controller.currentUser.value?.country ??
                                    "dummy",
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: AppColors.gray,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.settings,
                              color: AppColors.lightGray,
                            ),
                          ),
                          //SizedBox(width: 2),
                          IconButton(
                            onPressed: () => controller.logout(),
                            icon: const Icon(
                              Icons.login,
                              color: AppColors.lightGray,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16),
                child: Container(
                  // height: 200,
                  width: double.infinity,
                  // width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey, // Shadow color
                        blurRadius: 10, // Blur radius
                        spreadRadius: 2, // Spread radius
                        offset: Offset(5, 5), // Shadow offset (dx, dy)
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Dashboard",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: controller.boxItems.length,

                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 1,
                              ),
                          itemBuilder: (context, index) {
                            final item = controller.boxItems[index];
                            return InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(16),
                                    ),
                                  ),
                                  builder: (context) {
                                    return Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        padding: EdgeInsets.all(16),
                                        height: 250, // Adjust height as needed
                                        width: double.infinity,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item['text'],
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            Text(
                                              "More details about ${item['text']} go here.",
                                            ),
                                            // You can add buttons, icons, or other widgets
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey, // Shadow color
                                      blurRadius: 5, // Blur radius
                                      spreadRadius: 1, // Spread radius
                                      offset: Offset(
                                        2,
                                        2,
                                      ), // Shadow offset (dx, dy)
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,

                                  children: [
                                    Image.asset(
                                      item['icon'],
                                      width: 30,
                                      height: 30,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      item['text'],
                                      style: const TextStyle(
                                        //overflow: ,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
