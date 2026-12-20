import 'package:material_ui/material_ui.dart';
import 'package:shopforge_demo/common/resources/app_resources/app_strings.dart';

class PageNotFound extends StatelessWidget {
  const PageNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(),
      body: Center(
        child: Text(
          AppStrings.pageNotFound,
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ),
    );
  }
}
