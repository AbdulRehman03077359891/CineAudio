import 'package:cineaudio/Pages/Firebase/Screens/signin.dart';
import 'package:cineaudio/Pages/User/Screens/main_screen.dart';
import 'package:cineaudio/Helpers/Widgets/notification_message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FireController extends GetxController {
  RxBool isBusy = false.obs;
  final RxString _uid = ''.obs;
  final RxMap<String, dynamic> userData = <String, dynamic>{}.obs;


  // Loading indicator
  setBusy(value) {
    isBusy.value = value;
    update();
  }

  // FireBase SignUp userEmail/password
  Future<UserCredential?> registerUser(userEmail, password, userName, userType) async {
    try {
      setBusy(true);

      final FirebaseAuth auth = FirebaseAuth.instance;

      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
          email: userEmail, password: password);
      final user = userCredential.user;

      _uid.value = user!.uid;

      fireStoreDBase(userName, userEmail, password, userType);

      return userCredential;
    } on FirebaseAuthException catch (e) {
      setBusy(false);
      if (e.code == 'weak-password') {
        notify("error", "The password provided is too weak.");
      } else if (e.code == 'userEmail-already-in-use') {
        notify("error", "userEmail already registered");
      }
    } catch (e) {
      setBusy(false);
      notify("error", "Firebase ${e.toString()}");
    }
    finally{
      setBusy(false);
    }
    return null;
  }

  // Storing Data --Firestore Database
  Future<void> fireStoreDBase(userName, userEmail, password, userType) async {
    try {
      var dBaseInstance = FirebaseFirestore.instance;
      CollectionReference dBaseRef = dBaseInstance.collection(userType);

      var userObj = {
        "userName": userName,
        "userEmail": userEmail,
        "password": password,
        "userUid": _uid.value,
        "userType": userType,
      };

      await dBaseRef.doc(_uid.value).set(userObj);
      notify('Success', 'User Registered Successfully');
      Get.off(const SignIn());

      setBusy(false);

    } catch (e) {
      notify("error", "Database ${e.toString()}");
      setBusy(false);
    }
  }

  // Auto LogIn preferences
  Future<void> setPreference(Map<String, dynamic> userData) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setBool("Login", true);
    pref.setString("userType", userData["userType"]);
    pref.setString("userEmail", userData["userEmail"]);
    pref.setString("userName", userData["userName"]);
    pref.setString("userUid", userData["userUid"]);
  }

  Future<void> logOut() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.clear();
    Get.offAll(const SignIn());
  }

  // User Data when LoginUser
  Future<UserCredential?> logInUser(String userEmail, String password) async {
    try {
      setBusy(true);
      final FirebaseAuth auth = FirebaseAuth.instance;

      UserCredential userCredential = await auth.signInWithEmailAndPassword(
          email: userEmail, password: password);
      final user = userCredential.user;

      fireBaseDataFetch(user);
      return userCredential;
    } on FirebaseAuthException catch (e) {
      setBusy(false);
      if (e.code == 'weak-password') {
        notify('error', 'The password provided is too weak.');
      } else if (e.code == 'userEmail-already-in-use') {
        notify("error", "The userEmail address is already in use by another user.");
      } else if (e.code == "invalid-credential") {
        notify("error", "invalid-credential: ${e.toString()}");
      }
    } catch (e) {
      setBusy(false);
      notify("error", e.toString());
    } finally {setBusy(false);}
    return null;
  }

  // FireBase DataBase DataFetch
  Future<void> fireBaseDataFetch(user,) async {
    setBusy(true);
    await FirebaseFirestore.instance
        .collection("user")
        .doc(user.uid)
        .get()
        .then((DocumentSnapshot documentSnapshot) async {
      if (documentSnapshot.exists) {
        var data = documentSnapshot.data() as Map;
        userData.value = Map<String, dynamic>.from(data);
        setBusy(false);
        setPreference(userData);

        Get.offAll(MainScreen(
            userUid: userData["userUid"],
            userName: userData["userName"],
            userEmail: userData["userEmail"],
          ));
      
      }
    });
  }
}
