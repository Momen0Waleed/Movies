

class AppValidators {
  AppValidators._();

  static String? validateEmail(String? val) {
    RegExp emailRegex = RegExp(
        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    if (val == null) {
      return 'This field is required';
    } else if (val.trim().isEmpty) {
      return 'This field is required';
    } else if (emailRegex.hasMatch(val) == false) {
      return 'Enter valid email (ex: example@domain.tld)';
    } else {
      return null;
    }
  }

  // lib/utils/app_validators.dart

  static String? validatePassword(String? val) {
    if (val == null || val.isEmpty) {
      return 'This field is required';
    }

    final RegExp passwordRegExp =
    RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>]).{9,}$');

    if (!passwordRegExp.hasMatch(val)) {
      return 'Password should be > 8 digits and contains number,small letter,capital letter and special character';
    }

    return null;
  }

  static String? validateConfirmPassword(String? val, String? password) {
    if (val == null || val.isEmpty) {
      return 'This field is required';
    } else if (val != password) {
      return 'Not the same password';
    } else {
      return null;
    }
  }

  // static String? validateUsername(String? val) {
  //   RegExp usernameRegex = RegExp(r'^[a-zA-Z0-9,.-]+$');
  //   if (val == null) {
  //     return 'This field is required';
  //   } else if (val.isEmpty) {
  //     return 'This field is required';
  //   } else if (!usernameRegex.hasMatch(val)) {
  //     return 'Enter valid username';
  //   } else {
  //     return null;
  //   }
  // }
  static String? validateFullName(String? val) {
    if (val == null || val.trim().isEmpty) {
      return 'This field is required';
    }
    final RegExp nameRegExp = RegExp(r'^[a-zA-Z\s]+$');

    if (!nameRegExp.hasMatch(val)) {
      return 'Please enter a valid name (letters only)';
    }

    return null;
  }


  static String? validatePhoneNumber(String? val) {
    if (val == null || val.trim().isEmpty) {
      return 'This field is required';
    }

    final phoneNumber = val.trim();

    final RegExp phoneRegex = RegExp(r'^\+201[0125][0-9]{8}$');

    if (!phoneRegex.hasMatch(phoneNumber)) {
      return 'Number must be in the format +201xxxxxxxxx';
    }
    return null;
  }




}
