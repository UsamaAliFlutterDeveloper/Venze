import 'package:get/get.dart';
import 'package:venuze/app/modules/dashboard/controllers/dashboard_controller.dart';

class DashboardBindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<DashBoardController>(() => DashBoardController());
  }
}