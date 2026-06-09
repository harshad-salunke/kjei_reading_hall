import 'dart:convert';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kjei_reading_hall/Models/AttendanceModle.dart';
import 'package:kjei_reading_hall/Models/UserModle.dart';

import 'package:kjei_reading_hall/pages/HomeScreen/dashboard.dart';
import 'package:kjei_reading_hall/pages/NotificationScreen/notification.dart';
import 'package:kjei_reading_hall/pages/QRScreen/qr_scanScreen.dart';
import 'package:kjei_reading_hall/pages/RecordScreen/record.dart';
import 'package:kjei_reading_hall/pages/SettingScreen/setting.dart';

import 'FirebaseDAO/DatabaseDAO.dart';

class Home extends StatefulWidget {
  UserModel userModel;
Home(this.userModel);
  @override
  State<Home> createState() => _HomeState();
}


class _HomeState extends State<Home> {
  DatabaseDAO databaseDAO=new DatabaseDAO();
  AttendanceModle attendanceModle=AttendanceModle('-- --  -- -- --', '', 'name', 'month', 'date', 'total_study', 'id', 'timestamp');
  bool isLoaded=false;
late final List<Widget> Screens ;
void callbackFromDashBoard(AttendanceModle Modle,bool isloading){
   attendanceModle=Modle;
   isLoaded=isloading;
}
void seeMoreCallback(){
  setState(() {
    currentTab = 1;
  });
}
@override
  void initState() {
//
 Screens= [
    DashBoardScreen(userModel:widget. userModel,callback: callbackFromDashBoard,seemorecallback: seeMoreCallback,),
    RecordScreen(userModel: widget.userModel,),
    NotificationScreen(userModel:widget. userModel,),
    SettingScreen(userModel: widget.userModel,)
  ];
  }

  int currentTab = 0;
  PageStorageBucket bucket = PageStorageBucket();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: PageStorage(
        child: Screens[currentTab],
        bucket: bucket,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            currentTab = 0;
          });
          if(isLoaded){
            setAttedance();
          }else{
            final snackBar = SnackBar(
              elevation: 0,
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.transparent,
              content: AwesomeSnackbarContent(
                title: 'Please Wait !',
                message: 'Your Data is Loading !',
                contentType: ContentType.warning,
              ),
            );
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(snackBar);
          }
        },
        child: Icon(Icons.qr_code_scanner),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(

        shape: CircularNotchedRectangle(),
        notchMargin: 10,
        child: Container(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MaterialButton(
                    minWidth: 20,

                    onPressed: () {
                      setState(() {
                        currentTab = 0;
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.home,
                          color: currentTab == 0 ? Colors.black : Colors.grey,
                        ),
                        SizedBox(height: 2,),

                        Text(
                          'Home',
                          style: TextStyle(
                            fontSize: 12,
                              color:
                                  currentTab == 0 ? Colors.black : Colors.grey),
                        )
                      ],
                    ),

                  ),
                  MaterialButton(
                    minWidth: 20,

                    onPressed: () {
                      setState(() {
                        currentTab = 1;
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.book_outlined,
                          color: currentTab == 1 ? Colors.black : Colors.grey,
                        ),
                        SizedBox(height: 2,),
                        Text(
                          'Productive',
                          style: TextStyle(
                            fontSize: 12,
                              color:
                                  currentTab == 1 ? Colors.black : Colors.grey),

                        )
                      ],
                    ),

                  )
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MaterialButton(
                    minWidth: 20,

                    onPressed: () {
                      setState(() {
                        currentTab = 2;
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications_active,
                          color: currentTab == 2 ? Colors.black : Colors.grey,
                        ),
                        SizedBox(height: 2,),

                        Text(
                          'Notifications',
                          style: TextStyle(
                            fontSize: 12,
                              color:
                                  currentTab == 2 ? Colors.black : Colors.grey),
                        )
                      ],
                    ),

                  ),
                  MaterialButton(
                    minWidth: 20,

                    onPressed: () {
                      setState(() {
                        currentTab = 3;
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.settings,
                          color: currentTab == 3 ? Colors.black : Colors.grey,
                        ),
                        SizedBox(height: 2,),

                        Text(
                          'Settings',
                          style: TextStyle(
                            fontSize: 12,
                              color:
                                  currentTab == 3 ? Colors.black : Colors.grey),
                        )
                      ],
                    ),

                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void setAttedance() {

    if(attendanceModle.checkin=='-- --  -- -- --' || attendanceModle.checkout=='' ){
      // Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){return Calender();}));

      Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){return QR_ScanScreen(attendanceModle,widget.userModel);}));
    } else{
      final snackBar = SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        content: AwesomeSnackbarContent(
          title: 'Hii , there!',
          message: 'Your Entry Already Present!',
          contentType: ContentType.warning,
        ),
      );
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(snackBar);
    }



  }




}
