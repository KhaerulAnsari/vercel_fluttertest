import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';

import 'package:supabase_test/core/constants/logger.dart';
import 'package:supabase_test/data/datasources/user_remote_datasource.dart';
import 'package:supabase_test/data/models/request/auth_request.dart';
import 'package:supabase_test/data/models/response/user_model.dart';

class AuthRemoteDatasource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final UserRemoteDatasource _userRemoteDatasource = UserRemoteDatasource();

  // Future<Either<String, String>> signUp(AuthRequest data) async {
  //   try {
  //     UserCredential credential = await _auth.createUserWithEmailAndPassword(
  //       email: data.email,
  //       password: data.password,

  //     );

  //     final user = UserModel(uuid: credential.user!.uid, name: data.name!, phone: data.phoneNumber!, email: data.email, profilePicture: data.imageUrl ??'');

  //     await _userRemoteDatasource.createUser(user, null);

  //     return right(credential.user!.uid);
  //   } on FirebaseAuthException catch (error) {
  //     return left(error.message ?? "An unknown error occurred.");
  //   } catch (error) {
  //     return left("Terjadi kesalahan yang tidak diketahui.");
  //   }
  // }

  Future<Either<String, String>> signUp(AuthRequest data) async {
    try {
      /// 1️⃣ buat akun di Firebase
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: data.email,
        password: data.password,
      );

      final firebaseUser = credential.user;

      if (firebaseUser == null) {
        return left("Gagal membuat akun Firebase");
      }

      /// 2️⃣ buat model user untuk Supabase
      final user = UserModel(
        key: firebaseUser.uid,
        name: data.name!,
        phone: data.phoneNumber!,
        email: data.email,
        profilePicture: data.imageUrl ?? '',
      );

      Logger().d('User model created: ${user.toString()}');

      /// 3️⃣ simpan ke Supabase
      final result = await _userRemoteDatasource.createUser(user, null);

      /// 4️⃣ jika gagal → rollback Firebase
      return result.fold(
        (error) async {
          
          AppLogger().loggerFailure(
            tag: "AuthRemoteDatasource",
            "Failed to create user in Supabase ${error.toString()}",
          );
          await firebaseUser.delete();
          return left(error);
        },
        (success) {
          return right(firebaseUser.uid);
        },
      );
    } on FirebaseAuthException catch (error) {
      AppLogger().loggerFailure(
        tag: "SignUp",
        "Failed to sign up user ${error.message}",
        data: error.code,
      );

      return left(error.message ?? "An unknown error occurred.");
    } catch (error) {
      AppLogger().loggerFailure(
        tag: "SignUp",
        "Failed to sign up user ${error.toString()}",
      );

      return left("Terjadi kesalahan yang tidak diketahui.");
    }
  }

  Future<Either<String, String>> signIn(AuthRequest data) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: data.email,
        password: data.password,
      );

      AppLogger().loggerSuccess(
        tag: "SignIn",
        "User signed in successfully",
        data: credential.user!.uid,
      );

      return right(credential.user!.uid);
    } on FirebaseAuthException catch (error) {
      AppLogger().loggerFailure(
        tag: "SignIn",
        "Failed to sign in user ${error.message} ${data.email} ${data.password}",
        data: error.code,
      );

      return left(error.message ?? "An unknown error occurred.");
    } catch (error) {
      AppLogger().loggerFailure(
        tag: "SignIn",
        "Failed to sign in user",
        data: error.toString(),
      );
      return left("Terjadi kesalahan yang tidak diketahui.");
    }
  }

  Future<Either<String, String>> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);

      AppLogger().loggerSuccess(
        tag: "ResetPassword",
        "Password reset email sent successfully",
        data: email,
      );
      return right('Link reset password berhasil dikirim ke email.');
    } on FirebaseAuthException catch (error) {
      AppLogger().loggerFailure(
        tag: "ResetPassword",
        "Failed to reset password",
        data: error.message,
      );
      return left(error.message ?? "An unknown error occurred.");
    } catch (error) {
      return left("Terjadi kesalahan yang tidak diketahui.");
    }
  }

  Future<Either<String, String>> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return left("Google sign-in was cancelled by the user.");
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      AppLogger().loggerSuccess(
        tag: "GoogleSignIn",
        "User signed in with Google successfully",
        data: userCredential.user!.uid,
      );

      return right(userCredential.user!.uid);
    } on PlatformException catch (error) {
      AppLogger().loggerFailure(
        tag: "GoogleSignIn",
        "Failed to sign in with Google ${error.message}",
        data: error.code,
      );
      return left(error.message ?? "An unknown error occurred.");
    } catch (error) {
      AppLogger().loggerFailure(
        tag: "GoogleSignIn",
        "Failed to sign in with Google",
        data: error.toString(),
      );
      return left("Terjadi kesalahan yang tidak diketahui.");
    }
  }

  Future<Either<String, String>> signOut() async {
    try {
      await _auth.signOut();
      await _googleSignIn.signOut();

      AppLogger().loggerSuccess(tag: "SignOut", "User signed out successfully");

      return right('User signed out successfully.');
    } on FirebaseAuthException catch (error) {
      AppLogger().loggerFailure(
        tag: "SignOut",
        "Failed to sign out user ${error.message}",
        data: error.code,
      );
      return left(error.message ?? "An unknown error occurred.");
    } catch (error) {
      AppLogger().loggerFailure(
        tag: "SignOut",
        "Failed to sign out user",
        data: error.toString(),
      );
      return left("Terjadi kesalahan yang tidak diketahui.");
    }
  }
}
