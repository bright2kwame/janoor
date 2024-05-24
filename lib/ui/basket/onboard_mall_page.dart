import 'package:flutter/material.dart';
import 'package:jaanor/ui/mall/mall_list_page.dart';

class OnboardMallPage extends StatefulWidget {
  const OnboardMallPage({super.key});

  @override
  State<OnboardMallPage> createState() => _OnboardMallPageState();
}

class _OnboardMallPageState extends State<OnboardMallPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {}

  @override
  Widget build(BuildContext context) {
    return const MallListPage(
      includeAppBar: true,
    );
  }
}
