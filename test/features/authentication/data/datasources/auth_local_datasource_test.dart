import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:virtual_assistant/features/authentication/data/datasources/auth_local_datasource.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;
  late AuthLocalDataSourceImpl dataSource;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    dataSource = AuthLocalDataSourceImpl(sharedPreferences: prefs);
  });

  test('cacheTokens stores access and refresh tokens', () async {
    await dataSource.cacheTokens('access123', 'refresh123');

    expect(await dataSource.getAccessToken(), 'access123');
    expect(await dataSource.getRefreshToken(), 'refresh123');
  });

  test('hasValidToken reflects access token presence', () async {
    expect(await dataSource.hasValidToken(), isFalse);

    await dataSource.cacheTokens('stored-token', '');

    expect(await dataSource.hasValidToken(), isTrue);
  });

  test('clearTokens removes all cached auth values', () async {
    await dataSource.cacheTokens('token', 'refresh');
    await dataSource.cacheUserId('user-123');

    await dataSource.clearTokens();

    expect(await dataSource.getAccessToken(), isNull);
    expect(await dataSource.getRefreshToken(), isNull);
    expect(await dataSource.getUserId(), isNull);
  });
}
