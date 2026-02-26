import 'dart:ui';

class AppConstant {
  static List<Map<String,dynamic>> boarding=[
    {
      'image':'aasert/img/qulity_img.webp',
      'title':'Quality',
      'desc':'Sell your farm fresh products directly to\n consumers, cutting out the middleman and\n reducing emissions of the global supply chain.',
       'color':0xFF5EA25F,
    },
    {
      'image':'aasert/img/Convenient_img.webp',
      'title':'Convenient',
      'desc':'Our team of delivery drivers will make sure\n your orders are picked up on time and\n promptly delivered to your customers.',
      'color':0xFFD5715B,
    },
    {
      'image':'aasert/img/Local_img.webp',
      'title':'Local',
      'desc':"We love the earth and know you do too! Join us in reducing our local carbon footprint one order at a time.",
      'color':0xFFF8C569,
    },
  ];
  /// list of state
  static Set<String>state={
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Andaman and Nicobar Islands',
    "Assam",
    'Bihar',
    'Chhattisgarh',
    'Chandigarh',
    'Dadra and Nagar Haveli and Daman and Diu',
    'Delhi (NCT)',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jharkhand',
    'Jammu and Kashmir',
    'Karnataka',
    'Kerala',
    'Ladakh',
    'Lakshadweep',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Punjab',
    'Puducherry',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
  };
  /// week list
  static List<Map<String,dynamic>>week=[
    {
      'day':'M',
    },
    {
      'day':'T'
    },
    {
      'day': 'W',
    },
    {
      'day':'Th',
    },
    {
      'day':'F',
    },
    {
      'day':'S',
    },
    {
    'day':'Su',
  }];
  /// time list
  static List<String> timeSlots = [
    "8:00am - 10:00am",
    "10:00am - 1:00pm",
    "1:00pm - 4:00pm",
    "4:00pm - 7:00pm",
    "7:00pm - 10:00pm",
  ];
}