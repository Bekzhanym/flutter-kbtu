import 'package:week14/core/errors/api_exception.dart';
import 'package:week14/features/users/models/address_model.dart';
import 'package:week14/features/users/models/geo_model.dart';
import 'package:week14/features/users/models/user_model.dart';
import 'package:week14/features/users/models/users_result.dart';
import 'package:week14/features/users/repository/user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  final bool fail;
  final Duration delay;

  static const users = [
    User(
      id: 1,
      name: 'Aigerim Sadykova',
      username: 'aigerim',
      email: 'aigerim@kbtu.kz',
      phone: '+7 701 111 2233',
      website: 'kbtu.kz',
      address: Address(
        street: 'Tole Bi',
        suite: '59',
        city: 'Almaty',
        zipcode: '050000',
        geo: Geo(lat: 43.2557, lng: 76.9437),
      ),
      company: (name: 'KBTU', catchPhrase: 'Learn by building'),
    ),
    User(
      id: 2,
      name: 'Daniyar Omarov',
      username: 'daniyar',
      email: 'daniyar@kbtu.kz',
      phone: '+7 702 444 5566',
      website: null,
      address: Address(
        street: 'Mangilik El',
        suite: '55/11',
        city: 'Astana',
        zipcode: '010000',
        geo: Geo(lat: 51.0909, lng: 71.4187),
      ),
      company: (name: 'Astana Hub', catchPhrase: 'Ship it'),
    ),
  ];

  Future<void> _wait() async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (fail) throw const NoConnectionException();
  }

  @override
  Future<UsersResult> getAll() async {
    await _wait();
    return (items: users, fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    await _wait();
    for (final u in users) {
      if (u.id == id) return u;
    }
    throw const NotFoundException();
  }

  @override
  Future<User> create(User draft) async {
    await _wait();
    return User(
      id: users.length + 1,
      name: draft.name,
      username: draft.username,
      email: draft.email,
      phone: draft.phone,
      website: draft.website,
      address: draft.address,
      company: draft.company,
    );
  }
}
