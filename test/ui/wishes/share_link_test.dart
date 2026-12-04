import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/ui/wishes/view_models/share_link.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Builds a link whose token stays after the "#", out of the requests to the server', () {
    AppConfig.appUrl = 'https://hollylist.example.fr';

    expect(
      buildShareLink('q3Xv9dK2pL0sT8wYbN4mZ1cR7eF6gH5jA2uI9oP3kQx'),
      'https://hollylist.example.fr/#/shared/q3Xv9dK2pL0sT8wYbN4mZ1cR7eF6gH5jA2uI9oP3kQx',
    );
  });
}
