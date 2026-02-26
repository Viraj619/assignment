import 'package:assignment/utils/text_helper.dart';
import 'package:assignment/utils/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConformationPage extends StatelessWidget {
  const ConformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Padding(
        padding:  EdgeInsets.symmetric(horizontal:30.w),
        child: Column(
          children: [
            SizedBox(height:184.59.h,),
            Image.asset("aasert/icons/done_ic.webp",height:80.41.w,width:120.61.w,),
            SizedBox(height:32.h,),
            Text("You’re all done!",style:mText32(),),
            SizedBox(height:24.h,),
            Text("Hang tight!  We are currently reviewing your account and will follow up with you in 2-3 business days. In the meantime, you can setup your inventory.",textAlign:TextAlign.center,style:mText12(),),
            SizedBox(height:316.h,),
            Button(onTap:(){}, child:CustomText2(title:'Got it!')),
          ],
        ),
      ),
    );
  }
}
