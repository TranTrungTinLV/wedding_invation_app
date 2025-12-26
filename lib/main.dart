import 'package:flutter/material.dart';

void main() {
  runApp(WeddingApp());
}

class WeddingApp extends StatelessWidget {
  const WeddingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        extendBodyBehindAppBar: false,
        extendBody: true,
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Container(
                height: MediaQuery.of(context).size.height,
                padding: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/wedding.png'),
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Text(
                        "28.12.2025",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Text(
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                      "${"Chúng ta đã cùng nhau đi qua nhiều thăng trầm để\nnhận ra rằng được ở bên nhau là điều quý giá nhất\nHôm nay, Trước sự chứng kiến của mọi người\ntừ khoảnh khắc này chúng ta nhẹ nhàng gọi nhau\nbằng hai tiếng Vợ - Chồng"}",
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
                              Image.asset('assets/signature_$index.png'),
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
            ],
          ),
        ),
      ),
    );
  }
}
