import 'package:flutter/material.dart';

class NoDataFoundWidget extends StatelessWidget {
  final String message;
  const NoDataFoundWidget({super.key, this.message = 'No data found'});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(message),
    );
  }
}
