import 'package:flutter/material.dart';

import 'package:news_app/utils/app_style.dart';

class MainErrorWidget extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onPressed;
  const MainErrorWidget({
    super.key,
    required this.onPressed,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        Text(errorMessage, style: Theme.of(context).textTheme.labelMedium),
        ElevatedButton(
          onPressed: onPressed,
          child: Text('try again', style: AppStyle.medium20Black),
        ),
      ],
    );
  }
}
