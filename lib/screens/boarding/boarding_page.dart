import 'package:assignment/app%20Constant/app_constant.dart';
import 'package:assignment/screens/login/login_page.dart';
import 'package:assignment/utils/text_helper.dart';
import 'package:assignment/utils/widgets.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BoardingPage extends StatefulWidget {
  const BoardingPage({super.key});

  @override
  State<BoardingPage> createState() => _BoardingPageState();
}

class _BoardingPageState extends State<BoardingPage>with SingleTickerProviderStateMixin{
  PageController pageController=PageController(initialPage:0);
  var currentIndex=0;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body:Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller:pageController,
              onPageChanged:(int index){
              currentIndex=index;
              setState(() {

              });
            },
              scrollDirection:Axis.horizontal,
              scrollBehavior:ScrollBehavior(),
              itemCount:AppConstant.boarding.length,
              itemBuilder:(context, index) {
                return Container(
                    height:double.infinity,
                       color:Color(AppConstant.boarding[index]['color'] as int),
                  child:Column(
                    children: [
                      /// image
                        Image.asset(AppConstant.boarding[index]['image'],height:422.h,width:391.w,),
                      Container(
                        height:422.h,
                        width:double.infinity,
                        decoration:BoxDecoration(
                            color:Colors.white,
                          borderRadius:BorderRadius.vertical(top:Radius.circular(52.w)),
                        ),
                        child:Column(
                          children: [
                            SizedBox(height:31.h,),
                            /// title
                            Text("${AppConstant.boarding[index]['title']}",textAlign:TextAlign.center,style:mText24(),),
                            SizedBox(height:40.h,),
                            Padding(
                              padding:  EdgeInsets.symmetric(horizontal:40.w),
                              /// desc
                              child: Text("${AppConstant.boarding[index]['desc']}",textAlign:TextAlign.center,style:mText14(),),
                            ),
                            SizedBox(height:27.h,),
                            /// slider container
                             DotsIndicator(dotsCount:AppConstant.boarding.length,
                              position:currentIndex.toDouble(),
                              decorator: DotsDecorator(
                                activeColor: Colors.black,
                                color: Colors.black38,
                                size: const Size.square(9.0),
                                activeSize: const Size(18.0, 9.0),
                                activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0.w)),
                              ),
                            ),
                            SizedBox(height: 60.h,),
                            /// button
                           SizedBox(
                             width: 236.w,
                             height: 60.h,
                             child: OutlinedButton(
                                onPressed: () {},
                                style:OutlinedButton.styleFrom (backgroundColor:Color(AppConstant.boarding[index]['color'] as int),),
                                child: Text(
                                  'Join the movement!',
                                  style: mText18(mColors: Colors.white),textAlign:TextAlign.center,
                                ),
                              ),
                           ),
                            SizedBox(height:16.h,),
                            UnderLineButton(onTap:(){
                              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) =>LoginPage(),));
                            }, title:'Login')

                          ],
                        ),
                      ),
                    ],
                  ),
                    );
              },),
          ),
        ],
      ),
    );
  }
}
