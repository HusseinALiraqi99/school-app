import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AuthCubit() : super(AuthInitial());

  Future<void> login(String email, String password) async {
    try {
      emit(AuthLoading());

      // تسجيل الدخول في Firebase
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // جلب الدور من Firestore (مثلاً من collection اسمها users)
      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      if (userDoc.exists) {
        String role = userDoc['role']; // teacher أو student
        emit(AuthSuccess(role: role));
      } else {
        emit(AuthFailure(message: "المستخدم غير موجود في قاعدة البيانات"));
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? "خطأ في تسجيل الدخول"));
    } catch (e) {
      emit(AuthFailure(message: "حدث خطأ غير متوقع"));
    }
  }

  Future<void> register(String email, String password, String role) async {
    try {
      emit(AuthLoading());

      // إنشاء حساب
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // حفظ بياناته في Firestore
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'email': email,
        'role': role, // student أو teacher
      });

      emit(AuthSuccess(role: role));
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? "فشل في إنشاء الحساب"));
    }
  }

  void logout() async {
    await _auth.signOut();
    emit(AuthInitial());
  }
}
