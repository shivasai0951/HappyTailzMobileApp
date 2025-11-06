import 'dart:convert';

import 'package:happy_tailz/constant/baseurl.dart';

class ConstantUrl{


  var healthCheck ='${BaseUrl().baseurl}/health';
  var login ='${BaseUrl().baseurl}/api/auth/login';
  var register ='${BaseUrl().baseurl}/api/auth/register';
  var profile ='${BaseUrl().baseurl}/api/profile';
  var hospitals ='${BaseUrl().baseurl}/api/hospitals';
  var grooming ='${BaseUrl().baseurl}/api/grooming';
  var breeding ='${BaseUrl().baseurl}/api/pets';
  var breedingPets ='${BaseUrl().baseurl}/api/breeding';
  var adminHospitals ='${BaseUrl().baseurl}/api/admin/hospitals';
  var adminPlan ='${BaseUrl().baseurl}/api/admin/plans';
  var adminGrooming ='${BaseUrl().baseurl}/api/admin/grooming';
  var adminBreeding ='${BaseUrl().baseurl}/api/pets';
  var passwordChange ='${BaseUrl().baseurl}/api/profile/password';
  var userList ='${BaseUrl().baseurl}/api/admin/users';
  var adminDashboard ='${BaseUrl().baseurl}/api/admin/dashboard';
  var walkingRequestAdmin ='${BaseUrl().baseurl}/api/walkingrequests';
  var walkingRequestHistory ='${BaseUrl().baseurl}/api/walkingrequests/me';
  var userDashboard ='${BaseUrl().baseurl}/api/dashboard';
  var plans ='${BaseUrl().baseurl}/api/plans';

}

///'requested', 'approved', 'assigned', 'completed', 'cancelled', 'rejected'
///pending', 'done', 'skipped', 'missed'