import 'package:flutter/material.dart';
import 'package:responsive_app/pages/widgets/responsive_widget.dart';

import 'widgets/drawer_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveWidget.isMobile(context);
    return Scaffold(
      appBar: AppBar(title: Text('Rsponsive App')),
      drawer: isMobile ?Drawer(child:  DrawerWidget(),): null,
      body: ResponsiveWidget(
          mobile: _buildMobile(),
          tablet: _buildTablate(),
          desktop: _buildesktop()),
    );
  }

  Widget _buildesktop() => Container(color: Colors.blue, child: Center(child: Text('Desktop Screen')));
  Widget _buildMobile() =>Container(color: Colors.red, child: Center(child: Text('Mobile Screen')));
  Widget _buildTablate() =>Container(color: Colors.green, child: Center(child: Text('Tablet Screen')));
}
