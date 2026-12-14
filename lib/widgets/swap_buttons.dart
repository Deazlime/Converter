import 'package:flutter/material.dart';

class SwapButton extends StatelessWidget 
{
  final VoidCallback onPressed;

  const SwapButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) 
  {
    return IconButton(
      icon: const Icon(Icons.swap_vert, size: 32),
      onPressed: onPressed,
      color: Theme.of(context).primaryColor,
    );
  }
}