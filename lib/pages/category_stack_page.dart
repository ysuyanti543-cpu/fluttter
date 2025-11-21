import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'category_cubit.dart';

class CategoryStackPage extends StatelessWidget {
  const CategoryStackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kategori Menu"),
        elevation: 2,
      ),
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.lightBlueAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Category buttons
          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: BlocBuilder<CategoryCubit, String>(
              builder: (context, selected) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    categoryButton(context, "Makanan", selected),
                    categoryButton(context, "Minuman", selected),
                    categoryButton(context, "Snack", selected),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget categoryButton(BuildContext context, String name, String selected) {
    final bool active = (name == selected);

    return GestureDetector(
      onTap: () => context.read<CategoryCubit>().select(name),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.white70,
          borderRadius: BorderRadius.circular(30),
          boxShadow: active
              ? [BoxShadow(color: Colors.black26, blurRadius: 10)]
              : [],
        ),
        child: Text(
          name,
          style: TextStyle(
            fontSize: 16,
            color: active ? Colors.blue : Colors.black54,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
