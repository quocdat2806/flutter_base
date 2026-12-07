/// Brand assets bundled in ui_kit (`assets/`). Load them with
/// `package: AppAssets.package`, e.g.
/// `Image.asset(AppImages.logo, package: AppAssets.package)`.
/// Another project replaces the files, keeping the names.
abstract final class AppAssets {
  static const package = 'ui_kit';
}

/// Raster images (1x, with 2.0x/3.0x/4.0x variants).
abstract final class AppImages {
  static const _dir = 'assets/images';
  static const background = '$_dir/background.png';
  static const launchIcon = '$_dir/launch_icon_app.png';
  static const logo = '$_dir/logo.png';
  static const onboarding = '$_dir/onboarding.png';
  static const otp = '$_dir/otp.png';
}

/// Precompiled icons (`.svg.vec`, from `assets/svgs-src`); render with
/// `VectorGraphic(loader: AssetBytesLoader(path, packageName: ...))`.
abstract final class AppSvgs {
  static const _dir = 'assets/svgs';
  static const arrowDown = '$_dir/arrow_down.svg.vec';
  static const calendar = '$_dir/calendar.svg.vec';
  static const check = '$_dir/check.svg.vec';
  static const close = '$_dir/close.svg.vec';
  static const delete = '$_dir/delete.svg.vec';
  static const edit = '$_dir/edit.svg.vec';
  static const eyeClose = '$_dir/eye_close.svg.vec';
  static const eyeOpen = '$_dir/eye_open.svg.vec';
  static const filter = '$_dir/filter.svg.vec';
  static const fingerprint = '$_dir/fingerprint.svg.vec';
  static const group = '$_dir/group.svg.vec';
  static const home = '$_dir/home.svg.vec';
  static const star = '$_dir/ic_star.svg.vec';
  static const location = '$_dir/location.svg.vec';
  static const lock = '$_dir/lock.svg.vec';
  static const medical = '$_dir/medical.svg.vec';
  static const medicalRecords = '$_dir/medical_records.svg.vec';
  static const notiHeader = '$_dir/noti_header.svg';
  static const notifi = '$_dir/notifi.svg.vec';
  static const notification = '$_dir/notification.svg.vec';
  static const phone = '$_dir/phone.svg.vec';
  static const profile = '$_dir/profile.svg.vec';
  static const qrCode = '$_dir/qr_code.svg.vec';
  static const report = '$_dir/report.svg.vec';
  static const search = '$_dir/search.svg.vec';
  static const time = '$_dir/time.svg.vec';
  static const userSquare = '$_dir/user_square.svg.vec';
}
