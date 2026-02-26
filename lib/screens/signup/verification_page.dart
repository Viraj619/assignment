//
// import 'dart:convert';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:pdf/widgets.dart' as pw;
//
// import '../../remote/provider.dart';
// import '../../utils/text_helper.dart';
// import '../../utils/widgets.dart';
// import 'business_hour_page.dart';
//
// class VerificationPage extends StatefulWidget {
//   const VerificationPage({super.key});
//
//   @override
//   State<VerificationPage> createState() => _VerificationPageState();
// }
//
// class _VerificationPageState extends State<VerificationPage> {
//   final ImagePicker _picker = ImagePicker();
//
//   Uint8List? generatedPdfBytes;
//   String? fileName;
//
//   Future<void> _openCameraAndGeneratePdf() async {
//     final XFile? image = await _picker.pickImage(
//       source: ImageSource.camera,
//       imageQuality: 80,
//     );
//
//     if (image == null) {
//       print("Image cancelled");
//       return;
//     }
//
//     final pdf = pw.Document();
//     final imageBytes = await image.readAsBytes();
//     final pdfImage = pw.MemoryImage(imageBytes);
//
//     pdf.addPage(
//       pw.Page(
//         build: (pw.Context context) {
//           return pw.Center(
//             child: pw.Image(pdfImage),
//           );
//         },
//       ),
//     );
//
//     final pdfBytes = await pdf.save();
//
//     print("PDF Generated Length: ${pdfBytes.length}");
//
//     setState(() {
//       generatedPdfBytes = pdfBytes;
//       fileName = "usda_registration.pdf";
//     });
//   }
//
//   Future<void> _retrieveLostData() async {
//     final LostDataResponse response = await _picker.retrieveLostData();
//
//     if (response.isEmpty) return;
//
//     final XFile? file = response.file;
//
//     if (file != null) {
//       await _generatePdf(file);
//     }
//   }
//
//   void _removeFile() {
//     setState(() {
//       generatedPdfBytes = null;
//       fileName = null;
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar:AppBar(
//           forceMaterialTransparency:true,
//           title:Padding(
//             padding:  EdgeInsets.only(left:20.w),
//             child: Text("FarmerEats",style:mText16(mColors:Colors.black),),
//           )),
//       body:Padding(
//         padding:  EdgeInsets.symmetric(horizontal:30.w),
//         child: Column(
//           children: [
//             SizedBox(height:32.h),
//             Align(
//                 alignment:Alignment.centerLeft,
//                 child: Text("Signup 3 of 4",style:mText14(mColors:Colors.grey),)),
//             SizedBox(height:7.h,),
//             Align(
//                 alignment:Alignment.centerLeft,
//                 child: Text("Verification",style:mText32())),
//             SizedBox(height:24.h,),
//             Text('Attached proof of Department of Agriculture registrations i.e. Florida Fresh, USDA Approved, USDA Organic',style:mText14(mColors:Colors.grey),),
//             SizedBox(height:57.h,),
//             Row(
//               mainAxisAlignment:MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('Attach proof of registration',style:mText14()),
//                 IconButton(onPressed:(){
//                   _openCameraAndGeneratePdf();
//                 },style:IconButton.styleFrom(backgroundColor:Color(0xFFD5715B)),icon:Icon(Icons.camera_alt_outlined,size:23.sp,color:Colors.white,))
//               ],
//             ),
//             SizedBox(height:40.h,),
//
//             /// Show PDF Name
//             // if (generatedPdfBytes != null)
//               generatedPdfBytes!=null?
//               Container(
//                 width: 330.w,
//                 height:40.h,
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade200,
//                   borderRadius: BorderRadius.circular(8.w),
//                 ),
//                 child: Row(
//                   children: [
//                     const Icon(Icons.picture_as_pdf, color: Colors.red),
//                      SizedBox(width: 10.w),
//                     Expanded(
//                       child: Text(
//                         fileName ?? "",
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: _removeFile,
//                       child: const Icon(Icons.close),
//                     ),
//                   ],
//                 ),
//               )
//               :SizedBox( width: 330.w,
//                 height:40.h,),
//             SizedBox(height:308.h,),
//
//             Row(
//               mainAxisAlignment:MainAxisAlignment.spaceBetween,
//               children: [
//                 IconButton(onPressed: (){
//                   Navigator.pop(context);
//                 }, icon:Icon(Icons.arrow_back,size: 26.sp,color:Colors.black,)),
//                 Continue_Button(onTap:(){
//                   if (generatedPdfBytes!= null) {
//                     String base64Pdf = base64Encode(generatedPdfBytes!);
//                     context.read<SignupProvider>().setVerification(registrationProof:base64Pdf);
//                     Navigator.push(context,MaterialPageRoute(builder:(context) => BusinessHourPage(),));
//
//                   }
//                   else{
//                     AppSnackBar.info(context, "Please attach registration proof");
//                   }
//                 }, title:'Continue')
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:provider/provider.dart';

import '../../remote/provider.dart';
import '../../utils/text_helper.dart';
import '../../utils/widgets.dart';
import 'business_hour_page.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  final ImagePicker _picker = ImagePicker();

  Uint8List? generatedPdfBytes;
  String? fileName;

  @override
  void initState() {
    super.initState();
    _retrieveLostData();
  }

  /// Open Camera
  Future<void> _openCameraAndGeneratePdf() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image == null) return;

    await _generatePdf(image);
  }

  /// Generate PDF
  Future<void> _generatePdf(XFile image) async {
    final imageBytes = await image.readAsBytes();

    final pdf = pw.Document();
    final pdfImage = pw.MemoryImage(imageBytes);

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Center(
          child: pw.Image(pdfImage),
        ),
      ),
    );

    final pdfBytes = await pdf.save();

    if (!mounted) return;

    setState(() {
      generatedPdfBytes = pdfBytes;
      fileName = "usda_registration.pdf";
    });
  }

  /// Handle Lost Camera Data (IMPORTANT)
  Future<void> _retrieveLostData() async {
    final LostDataResponse response = await _picker.retrieveLostData();
    if (response.isEmpty) return;

    final XFile? file = response.file;
    if (file != null) {
      await _generatePdf(file);
    }
  }

  void _removeFile() {
    setState(() {
      generatedPdfBytes = null;
      fileName = null;
    });
  }

  void _continue() {
    if (generatedPdfBytes != null) {
      String base64Pdf = base64Encode(generatedPdfBytes!);

      context.read<SignupProvider>().setVerification(
        registrationProof: base64Pdf,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BusinessHourPage(),
        ),
      );
    } else {
      AppSnackBar.info(context, "Please attach registration proof");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: Text(
            "FarmerEats",
            style: mText16(mColors: Colors.black),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 32.h),

            Text(
              "Signup 3 of 4",
              style: mText14(mColors: Colors.grey),
            ),

            SizedBox(height: 7.h),

            Text(
              "Verification",
              style: mText32(),
            ),

            SizedBox(height: 24.h),

            Text(
              "Attached proof of Department of Agriculture registrations "
                  "i.e. Florida Fresh, USDA Approved, USDA Organic",
              style: mText14(mColors: Colors.grey),
            ),

            SizedBox(height: 57.h),

            /// Attach Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Attach proof of registration",
                  style: mText14(),
                ),
                IconButton(
                  onPressed: _openCameraAndGeneratePdf,
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFFD5715B),
                    minimumSize: Size(44.w, 44.h),
                  ),
                  icon: Icon(
                    Icons.camera_alt_outlined,
                    size: 22.sp,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height: 40.h),

            /// PDF Preview
            generatedPdfBytes != null
                ? Container(
              width: double.infinity,
              height: 45.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.picture_as_pdf,
                    color: Colors.red,
                    size: 22.sp,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Text(
                      fileName ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: mText14(),
                    ),
                  ),
                  GestureDetector(
                    onTap: _removeFile,
                    child: Icon(
                      Icons.close,
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            )
                : SizedBox(height: 45.h),

            const Spacer(),

            /// Bottom Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.arrow_back,
                    size: 26.sp,
                    color: Colors.black,
                  ),
                ),
                Continue_Button(
                  onTap: _continue,
                  child:CustomText(title:generatedPdfBytes!=null?"Submit":"Continue"),
                ),
              ],
            ),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}










