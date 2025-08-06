import 'package:flutter_modular/flutter_modular.dart';
import 'package:logic_app/easy_tasks/flutter_modular/screen_a.dart';
import 'package:logic_app/easy_tasks/flutter_modular/screen_b.dart';

import '../../dynamic_controllers/data/datasources/dynamic_field_datasources.dart';
import '../../dynamic_controllers/data/repository/dynamic_field_repository.dart';
import '../../dynamic_controllers/domain/repositories/dynamic_field_repository_impl.dart';
import '../../dynamic_controllers/domain/usecases/dynamic_field_usecase.dart';
import '../../dynamic_controllers/presentation/cubit/dynamic_field_cubit.dart';
import '../../dynamic_controllers/presentation/screens/dynamic_controller_screen.dart';
import 'home_screen.dart';
import 'message_services.dart';

class AppModule extends Module {
  @override
  void binds(Injector i) {
    i.add<DynamicFieldDatasource>(DynamicFieldDatasourceImpl.new);

    i.add<DynamicFieldRepository>(() => DynamicFieldRepositoryImpl(i.get<DynamicFieldDatasource>()));

    i.add<FetchDynamicFieldUseCase>(FetchDynamicFieldUseCase.new);

    i.add<DynamicFieldCubit>(() => DynamicFieldCubit(i.get<FetchDynamicFieldUseCase>()));
  }


  @override
  void routes(RouteManager r) {
    r.child('/', child: (_) => const DynamicFieldScreen());
    r.child('/screenA', child: (_) => const ScreenA());
    r.child('/screenB', child: (context) {
      final data = Modular.args.data;
      return ScreenB(data: data);
    });
  }
}