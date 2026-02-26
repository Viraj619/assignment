import 'package:assignment/app%20Constant/app_constant.dart';
import 'package:assignment/remote/provider.dart';
import 'package:assignment/screens/signup/verification_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/text_helper.dart';
import '../../utils/widgets.dart';

class FarminfoPage extends StatefulWidget {
  const FarminfoPage({super.key});

  @override
  State<FarminfoPage> createState() => _FarminfoPageState();
}

class _FarminfoPageState extends State<FarminfoPage> {
  String selectedState = '';
  final TextEditingController BusinessController = TextEditingController();
  final TextEditingController informationController = TextEditingController();
  final TextEditingController StreetInfoController = TextEditingController();
  final TextEditingController CityController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();

  @override
  void dispose() {
    BusinessController.dispose();
    informationController.dispose();
    StreetInfoController.dispose();
    CityController.dispose();
    pinCodeController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
          forceMaterialTransparency:true,
          title:Padding(
            padding:  EdgeInsets.only(left:20.w),
            child: Text("FarmerEats",style:mText16(mColors:Colors.black),),
          )),
      body:SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal:30.w),
          child: Column(
            children: [
              SizedBox(height:32.h),
              Align(
                  alignment:Alignment.centerLeft,
                  child: Text("Signup 2 of 4",style:mText14(mColors:Colors.grey),)),
              SizedBox(height:4.h,),
              Align(
                  alignment:Alignment.centerLeft,
                  child: Text("Farm Info",style:mText32())),
              SizedBox(height:40.h,),
              CustomTextField(icon:Icon(Icons.quora),controller:BusinessController, hintText:'Business Name'),
              SizedBox(height: 24.h,),
              CustomTextField(icon:Icon(Icons.insert_emoticon_outlined),controller:informationController, hintText:'Informal Name'),
              SizedBox(height: 24.h,),
              CustomTextField(icon:Icon(Icons.home_outlined),controller:StreetInfoController, hintText:'Street Address'),
              SizedBox(height: 24.h,),
              CustomTextField(icon:Icon(Icons.location_on_outlined),controller:CityController, hintText:'City'),
              SizedBox(height: 24.h,),
              Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  /// dropdown list
                  Container(
                    width:126.w,
                    height:48.h,
                    decoration:BoxDecoration(
                      color:Color(0xFFEEEDEC),
                      borderRadius:BorderRadius.circular(8.w),
                      border:Border.all(color:Colors.black)
                    ),
                    child: Padding(
                      padding:  EdgeInsets.only(left:5,bottom:10),
                      child: DropdownMenu(
                         initialSelection: selectedState,
                        inputDecorationTheme: const InputDecorationTheme(
                          hintStyle:TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                        menuStyle: const MenuStyle(
                          backgroundColor: WidgetStatePropertyAll(Colors.white),
                          fixedSize: WidgetStatePropertyAll(
                            Size(300, double.infinity),
                          ),
                        ),
                        hintText:'State',
                         textStyle:mText14(),
                        dropdownMenuEntries:AppConstant.state
                            .map((e) => DropdownMenuEntry(value: e, label: e))
                            .toList(),
                        onSelected: (v) => selectedState = v!,
                      ),
                    ),
                  ),
                  /// pin code text field
                  SizedBox(
                    width:188.w,
                    height:48.h,
                    child: TextField(
                      controller: pinCodeController,
                      keyboardType:TextInputType.number,
                      decoration: InputDecoration(
                        filled:true,
                        fillColor:Color(0xFFEEEDEC),
                        hintText:'Enter Zipcode',
                        hintStyle: TextStyle(
                            fontSize: 15.sp,
                            color:Colors.grey
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.w),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.w),
                        ),
                      ),
                    ),
                  ),

                ],
              ),
              SizedBox(height:200.h,),
              Padding(
                padding:  EdgeInsets.only(bottom:45.h),
                child: Row(
                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                  children: [
                   IconButton(onPressed: (){
                     Navigator.pop(context);
                   }, icon:Icon(Icons.arrow_back,size: 26.sp,color:Colors.black,)),
                    Continue_Button(onTap:(){
                      /// adding into helper model
                      if(BusinessController.text.isNotEmpty && informationController.text.isNotEmpty
                      && StreetInfoController.text.isNotEmpty && CityController.text.isNotEmpty
                      && selectedState.isNotEmpty && pinCodeController.text.isNotEmpty){
                        context.read<SignupProvider>().setFarmInfo(businessName: BusinessController.text,
                            informalName: informationController.text,
                            streetAddress: StreetInfoController.text,
                            city:CityController.text, state:selectedState, pinCode:int.parse(pinCodeController.text));
                          Navigator.push(context,MaterialPageRoute(builder: (context) => VerificationPage(),));
                      }else{
                        AppSnackBar.info(context,"Please fill the blancks!!");
                      }
                    }, child:CustomText(title:'Continue'))
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
