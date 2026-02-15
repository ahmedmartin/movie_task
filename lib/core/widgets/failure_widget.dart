import 'package:flutter/material.dart';

class FailureWidget extends StatelessWidget{
  final String message;
  final Function()? onTap;

  const FailureWidget({super.key, required this.message, this.onTap});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min, 
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message,style: const TextStyle(color: Colors.red,fontWeight: FontWeight.bold),),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.red[200],
                borderRadius: BorderRadius.circular(10)
              ),
              child: const Text('Retry',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
            ),
          )
        ],
      ),
    );
  }
}