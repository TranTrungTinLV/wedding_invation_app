import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(WeddingApp());
}

class WeddingApp extends StatelessWidget {
  const WeddingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(home: WiddingHome()),
    );
  }
}

class WiddingHome extends StatelessWidget {
  const WiddingHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: false,
      extendBody: true,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              padding: EdgeInsets.only(bottom: 20.h),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  /// ẢNH NỀN
                  Image.asset(
                    'assets/wedding.png',
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  ),

                  /// OVERLAY TỐ DƯỚI
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.15),
                          Colors.black.withOpacity(0.5),
                          Colors.black.withOpacity(0.75),
                        ],
                        stops: const [0.4, 0.6, 0.8, 1.0],
                      ),
                    ),
                  ),

                  /// NỘI DUNG CHỮ
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Text(
                          "28.12.2025",
                          style: GoogleFonts.quicksand(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          "Chúng ta đã cùng nhau đi qua nhiều thăng trầm để\n"
                          "nhận ra rằng được ở bên nhau là điều quý giá nhất\n"
                          "Hôm nay, Trước sự chứng kiến của mọi người\n"
                          "từ khoảnh khắc này chúng ta nhẹ nhàng gọi nhau\n"
                          "bằng hai tiếng Vợ - Chồng",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.quicksand(
                            color: Colors.white,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsetsGeometry.only(bottom: 20.0),
              child: Column(
                spacing: 20.0,
                children: [
                  Row(
                    children: List.generate(
                      2,
                      (index) => Expanded(
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/signature_$index.png',
                              height: 100,
                              filterQuality: FilterQuality.high,
                              fit: BoxFit.cover,
                            ),
                            Text("Trần Trung Tín"),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    "Một hành trình mới của chúng mình bắt đầu từ\nhôm nay",
                  ),
                ],
              ),
            ),

            GridView.count(
              // padding: EdgeInsets.symmetric(horizontal: 18),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              primary: true,
              // crossAxisSpacing: 10,
              // mainAxisSpacing: 10,
              crossAxisCount: 2,
              childAspectRatio: 2 / 3,
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.brown, width: 6),
                    image: DecorationImage(
                      image: AssetImage('assets/wife.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // !
                Column(
                  children: [
                    SizedBox(height: 20),
                    Text("Nhà gái"),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          // spacing: 3,
                          children: List.generate(
                            20,
                            (index) => Container(
                              decoration: BoxDecoration(
                                color: Colors.black45,
                                shape: BoxShape.circle,
                              ),
                              width: 2,
                              padding: EdgeInsets.all(3),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text("Ông..."), Text("Bà...")],
                          ),
                        ),
                        Text("Sài Gòn"),
                        SizedBox(height: 20),
                        Image.asset('assets/character_1.png', width: 70),
                        SizedBox(height: 20),
                        Text("Út nữ Nguyễn Thị Hồng Xuân"),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    SizedBox(height: 20),
                    Text("Nhà gái"),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 3,
                          children: List.generate(
                            20,
                            (index) => Container(
                              decoration: BoxDecoration(
                                color: Colors.black45,
                                shape: BoxShape.circle,
                              ),
                              width: 2,
                              padding: EdgeInsets.all(3),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text("Ông..."), Text("Bà...")],
                          ),
                        ),
                        Text("Sài Gòn"),
                        SizedBox(height: 20),
                        Image.asset('assets/character_2.png', width: 70),
                        SizedBox(height: 20),
                        Text("Út nữ Nguyễn Thị Hồng Xuân"),
                      ],
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.brown, width: 6),
                    image: DecorationImage(
                      image: AssetImage('assets/husband.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                10,
                (index) => Container(
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    shape: BoxShape.circle,
                  ),
                  width: 15.w,
                  padding: EdgeInsets.all(3),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20),
              child: Column(
                spacing: 20.h,
                children: [
                  Text(
                    "Thiệp mời",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Summerfun',
                      fontSize: 30.sp,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    "Tham dự lễ cưới Trung Tín & Hồng Xuân",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Mallong',
                      fontSize: 20.sp,
                    ),
                  ),
                  Row(
                    spacing: 10.w,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Ảnh trái - nhỏ hơn, thấp hơn
                      Expanded(
                        flex: 3,
                        child: AspectRatio(
                          aspectRatio: 9 / 16,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: AssetImage('assets/pic1.jpg'),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Ảnh giữa - lớn nhất, cao nhất
                      Expanded(
                        flex: 4,
                        child: Transform.translate(
                          offset: Offset(0, -30.h), // Nâng cao hơn
                          child: AspectRatio(
                            aspectRatio: 3 / 4, // Tỷ lệ portrait
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: AssetImage('assets/pic3.jpg'),
                                  fit: BoxFit.cover,
                                  filterQuality: FilterQuality.high,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Ảnh phải - nhỏ hơn, thấp hơn
                      Expanded(
                        flex: 3,
                        child: AspectRatio(
                          aspectRatio: 9 / 16,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: AssetImage('assets/pic2.jpg'),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Trân Trọng kính mời",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Mallong',
                      fontSize: 20.sp,
                    ),
                  ),
                  Text(
                    "QUÝ KHÁCH",
                    style: GoogleFonts.inter(
                      color: Color(0xff7A5A4A),
                      fontSize: 20.sp,
                    ),
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    "Đến dự Bữa Tiệc thân mật cùng Gia Đình chúng Tôi vào lúc",
                    style: GoogleFonts.inter(
                      color: Color(0xff7A5A4A),
                      fontSize: 20.sp,
                    ),
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    "Chủ Nhật",
                    style: GoogleFonts.inter(
                      color: Color(0xff7A5A4A),
                      fontSize: 20.sp,
                    ),
                  ),
                  Column(
                    spacing: 10.h,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 10.w,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  right: BorderSide(
                                    color: Color(0xff7A5A4A),
                                    width: 5.w,
                                  ),
                                ),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 20.sp),
                              child: Text(
                                "11h00",
                                style: GoogleFonts.inter(
                                  color: Color(0xff7A5A4A),
                                  fontSize: 20.sp,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              child: Column(
                                children: [
                                  Text(
                                    "28",
                                    style: GoogleFonts.inter(
                                      color: Color(0xff7A5A4A),
                                      fontSize: 25.sp,
                                    ),
                                  ),
                                  Text(
                                    "Tháng 12",
                                    style: GoogleFonts.inter(
                                      color: Color(0xff7A5A4A),
                                      fontSize: 20.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  left: BorderSide(
                                    color: Color(0xff7A5A4A),
                                    width: 5.w,
                                  ),
                                ),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 20.sp),
                              child: Text(
                                "2026",
                                style: GoogleFonts.inter(
                                  color: Color(0xff7A5A4A),
                                  fontSize: 20.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "(Tức ngày 10 tháng 11 năm Ất Tỵ)",
                        style: TextStyle(
                          color: Color(0xff7A5A4A),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Mallong",
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 10.w,
                          children: [
                            Image.asset("assets/material1.png", width: 60.w),
                            Column(
                              children: [
                                Text(
                                  "11h00\nĐón khách",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: Color(0xff4A4A4A),
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 10.w,
                          children: [
                            Image.asset("assets/material2.png", width: 60.w),
                            Column(
                              children: [
                                Text(
                                  "11h30\nKhai tiệc",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: Color(0xff4A4A4A),
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Text(
                    "Địa chỉ dự tiệc",
                    style: GoogleFonts.inter(
                      color: Color(0xff4A4A4A),
                      fontSize: 16.sp,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        "TƯ GIA NHÀ TRAI",
                        style: GoogleFonts.inter(
                          color: Color(0xff5A3E36),
                          fontSize: 26.sp,
                        ),
                      ),
                      Text(
                        "16 P.Phúc Minh, Phúc Diễn, Bắc Từ Liêm, Hà Nội,",
                        style: TextStyle(
                          color: Color(0xff7A5A4A),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Mallong",
                        ),
                      ),
                      Text(
                        "Chỉ đường",
                        style: TextStyle(
                          color: Color(0xff7A5A4A),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // !sdsa
            Container(
              height: MediaQuery.of(context).size.height,
              padding: EdgeInsets.only(bottom: 20.h),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  /// ẢNH NỀN
                  Image.asset(
                    'assets/pic3.jpg',
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  ),

                  /// OVERLAY TỐ DƯỚI
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.15),
                          Colors.black.withOpacity(0.5),
                          Colors.black.withOpacity(0.75),
                        ],
                        stops: const [0.4, 0.6, 0.8, 1.0],
                      ),
                    ),
                  ),

                  /// NỘI DUNG CHỮ
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Text(
                          "Wedding",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30.sp,
                            fontFamily: "Summerfun",
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 20.h,
                        ),
                        child: Column(
                          children: [
                            GridView.count(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              crossAxisCount: 7,

                              children: List.generate(
                                30,
                                (index) => Container(
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    image: index == 28
                                        ? const DecorationImage(
                                            image: AssetImage(
                                              'assets/love.png',
                                            ),
                                            fit: BoxFit.contain,
                                          )
                                        : null,
                                  ),
                                  child: Text(
                                    "${index + 1}",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              spacing: 20.w,
                              children: [
                                Transform.rotate(
                                  angle: pi / 10,
                                  child: Text(
                                    "Chi còn",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'RetroSignature',
                                      fontSize: 40.sp,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    spacing: 5.w,
                                    children: List.generate(
                                      4,
                                      (index) => Container(
                                        padding: EdgeInsets.all(10.sp),
                                        decoration: BoxDecoration(
                                          color: Colors.white,

                                          borderRadius: BorderRadius.circular(
                                            8.r,
                                          ),
                                        ),
                                        child: Column(
                                          children: [Text("1"), Text("ngày")],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "ALBUM ẢNH CƯỚI",
                    style: GoogleFonts.inter(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Ảnh lớn đầu tiên
                  Container(
                    width: double.infinity,
                    height: 300.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      image: DecorationImage(
                        image: AssetImage('assets/pic1.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),

                  // Hàng 3 ảnh nhỏ
                  Row(
                    spacing: 10.w,
                    children: [
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              image: DecorationImage(
                                image: AssetImage('assets/pic2.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              image: DecorationImage(
                                image: AssetImage('assets/pic3.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              image: DecorationImage(
                                image: AssetImage('assets/pic1.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // Hàng 2 ảnh dọc
                  Row(
                    spacing: 10.w,
                    children: [
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 3 / 4,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              image: DecorationImage(
                                image: AssetImage('assets/pic2.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 3 / 4,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              image: DecorationImage(
                                image: AssetImage('assets/pic3.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // Ảnh lớn cuối với text overlay
                  Container(
                    width: double.infinity,
                    height: 400.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      image: DecorationImage(
                        image: AssetImage('assets/pic1.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                          stops: [0.5, 1.0],
                        ),
                      ),
                      padding: EdgeInsets.all(20.sp),
                      alignment: Alignment.bottomCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "TRÂN TRỌNG",
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 16.sp,
                              letterSpacing: 3,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "BIẾT ƠN !",
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 3,
                            ),
                          ),
                        ],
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
