import 'package:flutter/material.dart';
import 'package:intro_flutter/components/custom_card.dart';
import 'package:intro_flutter/examples/simple_change_notifier_example.dart';
import 'package:intro_flutter/examples/value_notifier_counter_screen.dart';
import 'package:intro_flutter/pages/gps_page.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  CustomCard(
                      title: 'Counter Screen',
                      description: 'Feito por Zacharias',
                      icon: Icons.add_alarm_sharp,
                      destination: CounterScreenValueNotifier()),
                      CustomCard(
                      title: 'Página de Perfil',
                      description: 'Feito por Zacharias',
                      icon: Icons.add_alarm_sharp,
                      destination: SimpleChangeNotifierExample()),
                      CustomCard(
                      title: 'GPS / Localização',
                      description: 'Feito por Zacharias',
                      icon: Icons.location_on,
                      destination: GpsPage()),
                ],
                
              ),
            ),
          ],
        ),
      ),
    );
  }
}
