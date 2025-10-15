import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/clubs/view_club.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';

class CategoryRow extends StatelessWidget {
  final String? category;
  final String? clubid;
  final Color? color;

  CategoryRow({this.clubid, this.category, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.02,
      margin: EdgeInsets.only(top: 5),
      child: InkWell(
        onTap: () {
          Get.back();
          Get.to(() => ViewClub(
                clubid: clubid,
              ));
        },
        child: Row(
          children: [
            Icon(
              Icons.home,
              color: Style.AccentGreen,
              size: 18,
            ),
            Text(
              category!,
              style: TextStyle(
                  color: Style.AccentGrey,
                  fontSize: 13,
                  fontFamily: "InterBold"),
            ),
            SizedBox(
              width: 2,
            ),
            if (category!.length > 1)
              Text(
                ", ",
                style: TextStyle(color: color),
              ),
          ],
        ),
      ),
    );
  }
}
