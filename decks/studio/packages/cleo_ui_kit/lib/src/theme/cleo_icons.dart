/// A hand-drawn, stroke-based line icon — deliberately not a generic icon
/// font, matching docs/design/storybook/assets/css/icons.js. Render with
/// [CleoIcon].
class CleoIconData {
  const CleoIconData(this.assetName);

  final String assetName;
}

/// The full icon set ported from the storybook. Source of truth:
/// docs/design/storybook/assets/css/icons.js
abstract final class CleoIcons {
  static const home = CleoIconData('home');
  static const history = CleoIconData('history');
  static const gift = CleoIconData('gift');
  static const user = CleoIconData('user');
  static const chevronRight = CleoIconData('chevronRight');
  static const chevronLeft = CleoIconData('chevronLeft');
  static const search = CleoIconData('search');
  static const mapPin = CleoIconData('mapPin');
  static const phone = CleoIconData('phone');
  static const whatsapp = CleoIconData('whatsapp');
  static const bell = CleoIconData('bell');
  static const eye = CleoIconData('eye');
  static const eyeOff = CleoIconData('eyeOff');
  static const barcode = CleoIconData('barcode');
  static const star = CleoIconData('star');
  static const close = CleoIconData('close');
  static const logout = CleoIconData('logout');
  static const edit = CleoIconData('edit');
  static const plus = CleoIconData('plus');
  static const check = CleoIconData('check');
  static const shield = CleoIconData('shield');
  static const lock = CleoIconData('lock');
  static const mail = CleoIconData('mail');
  static const arrowRight = CleoIconData('arrowRight');
  static const ticket = CleoIconData('ticket');
  static const filter = CleoIconData('filter');
  static const calendar = CleoIconData('calendar');
  static const image = CleoIconData('image');
  static const camera = CleoIconData('camera');
  static const building = CleoIconData('building');
  static const sparkle = CleoIconData('sparkle');
  static const layers = CleoIconData('layers');
  static const grid = CleoIconData('grid');
  static const refresh = CleoIconData('refresh');
}
