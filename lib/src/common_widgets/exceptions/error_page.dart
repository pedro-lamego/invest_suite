import 'package:flutter/material.dart';

import 'package:invest_suite/src/constants/app_sizes.dart';

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: InvestSuiteErrorWidget());
  }
}

class InvestSuiteErrorWidget extends StatelessWidget {
  const InvestSuiteErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Looking for something?',
            ),
            gapH4,
            Center(
              child: Text(
                'If any error occured, please report it.',
              ),
            ),
            gapH32,
          ],
        ),
      ),
    );
  }
}
