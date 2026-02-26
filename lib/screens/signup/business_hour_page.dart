import 'package:assignment/app%20Constant/app_constant.dart';
import 'package:assignment/remote/provider.dart';
import 'package:assignment/screens/signup/bloc/sign_up_State.dart';
import 'package:assignment/screens/signup/bloc/sign_up_bloc.dart';
import 'package:assignment/screens/signup/bloc/sign_up_event.dart';
import 'package:assignment/screens/signup/conformation_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/text_helper.dart';
import '../../utils/widgets.dart';
import 'models/singup_model.dart';

class BusinessHourPage extends StatefulWidget {
   BusinessHourPage({super.key});

  @override
  State<BusinessHourPage> createState() => _BusinessHourPageState();
}

class _BusinessHourPageState extends State<BusinessHourPage> {
  int selectedDayIndex=-1;

  int selectedTimeIndex=-1;

  bool isLoading=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
          forceMaterialTransparency:true,
          title:Padding(
            padding:  EdgeInsets.only(left:20.w),
            child: Text("FarmerEats",style:mText16(mColors:Colors.black),),
          )),
      body:Padding(
        padding:  EdgeInsets.symmetric(horizontal:30.w),
        child: Column(
          children: [
            SizedBox(height:32.h),
            Align(
                alignment:Alignment.centerLeft,
                child: Text("Signup 4 of 4",style:mText14(mColors:Colors.grey),)),
            SizedBox(height:4.h,),
            Align(
                alignment:Alignment.centerLeft,
                child: Text("Business Hours",style:mText32())),
            SizedBox(height:24.h,),
            Text('Choose the hours your farm is open for pickups. This will allow customers to order deliveries.',style:mText14(mColors:Colors.grey),),
            SizedBox(height:40.h,),
            /// week list
            StatefulBuilder(builder:(context, setState) {
              return SizedBox(height:50.h,
                child:ListView.builder(scrollDirection: Axis.horizontal,

                  itemCount:AppConstant.week.length,
                  itemBuilder:(context, index) {
                    return GestureDetector(
                      onTap: (){
                        selectedDayIndex=index;
                        setState((){});
                      },
                      child: Container(
                        margin:EdgeInsets.only(left:12.w),
                        width:37.h,
                        height:36.h,
                        decoration:BoxDecoration(
                          color:selectedDayIndex==index?Color(0xFFD5715B):Color(0xFFEEEDEC),
                          borderRadius:BorderRadius.circular(8.w),
                        ),
                        child:Center(
                          child:Text(AppConstant.week[index]['day'],style:mText16(mColors:selectedDayIndex==index?Colors.white:Colors.black),),
                        ),
                      ),
                    );
                  },),
              );
            },),
            SizedBox(height:30.h,),
            /// Time Slots
           StatefulBuilder(builder:(context, setState) {
             return  Wrap(
               spacing: 12.w,
               runSpacing: 12.h,
               children: List.generate(AppConstant.timeSlots.length, (index) {
                 return _timeBox(
                   AppConstant.timeSlots[index],
                   selectedTimeIndex == index,
                       () {
                     setState(() {
                       selectedTimeIndex = index;
                     });
                   },
                 );
               }),
             );
           },),
            SizedBox(height:239.h,),
            /// continue button
            Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon:Icon(Icons.arrow_back,size: 26.sp,color:Colors.black,)),

                /// sign up Button
                BlocListener<SignUpBloc,SignUpState>(
                  listener: (context, state) {
                    if(state is LoadingSingState){
                      isLoading=true;
                      setState(() {

                      });
                    }
                    if (state is SuccessSingState) {
                      isLoading=false;
                      AppSnackBar.success(context,'Registered Successfully!');
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => ConformationPage()),
                            (route) => false,
                      );
                    }
                    if (state is FailureSingState) {
                      isLoading = false;
                      AppSnackBar.error(context, state.error);
                      setState(() {

                      });
                    }
                  },
                  child: Continue_Button(onTap:(){
                      /// VALIDATION
                      if (selectedDayIndex == -1 ||
                          selectedTimeIndex == -1) {

                        AppSnackBar.info(
                            context, "Please select day and time");
                        return;
                      }

                      String selectedDay =
                      AppConstant.week[selectedDayIndex]['day'];

                      String selectedTime =
                      AppConstant.timeSlots[selectedTimeIndex];

                      /// Save into provider
                      context.read<SignupProvider>()
                          .setBusinessHours(
                        selectedDay,
                        [selectedTime],
                      );

                      /// Get complete data
                      final signupProvider =
                      context.read<SignupProvider>();

                      final signupData = signupProvider.data;

                      /// Call Bloc
                      context.read<SignUpBloc>().add(
                        SingUser(
                          mSingModel: SingModel(
                            fullName: signupData.fullName!,
                            email: signupData.email!,
                            phone: signupData.phone!,
                            password: signupData.password!,
                            rePassword: signupData.rePassword!,
                            role: "farmer",
                            businessName: signupData.businessName!,
                            informalName: signupData.informalName!,
                            address: signupData.streetAddress!,
                            city: signupData.city!,
                            state: signupData.state!,
                            zipCode: signupData.pinCode!,
                            registrationProof:
                            signupData.registrationProof!,
                            businessHours:
                            signupData.businessHours!,
                          ),
                        ),
                      );


                  }, child:isLoading?Center(child:CircularProgressIndicator(color:Colors.white,),):CustomText(title:'Signup'))),
              ],
            ),
          ],
        ),
      ),
    );
  }

   Widget _timeBox(String text, bool isSelected, VoidCallback onTap) {
     return GestureDetector(
       onTap: onTap,
       child: Container(
         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
         decoration: BoxDecoration(
           color: isSelected ? Color(0xFFF8C569) :Color(0xFFEEEDEC),
           borderRadius: BorderRadius.circular(8.r),
         ),
         child: Text(
           text,
           style: TextStyle(
             color: isSelected ? Colors.white : Colors.black,
             fontSize: 14.sp,
           ),
         ),
       ),
     );
   }
}




