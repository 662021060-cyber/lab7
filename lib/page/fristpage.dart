import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab7/providers/counte_notifier.dart';
import 'package:lab7/providers/theme_notifier.dart';


class Fristpage extends ConsumerWidget {
  const Fristpage({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterProvider);
    final  themeMode = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Frist Page 060"),
        actions: [
          IconButton(onPressed: (){
            ref.read(themeProvider.notifier).toggleTheme();
          }, 
          icon: Icon(
            themeMode == ThemeMode.dark
            ? Icons.light_mode_outlined
            : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: Center(child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //ปุ่ม -
          IconButton(onPressed: (){
            //สามารถ + - ได้ .increment()
            ref.read(counterProvider.notifier).decrement();
          }, icon: Icon(Icons.remove_circle, size: 32)),

          const SizedBox(width: 16,),
          //กล่องตัวเลขที่แสดง
          Text(counter.toString(),style: const TextStyle(fontSize: 24)),

          const SizedBox(width: 16,),

          //ปุ่ม + 
          IconButton(onPressed: (){
            //สามารถ + - ได้ .increment()
            ref.read(counterProvider.notifier).increment();
          }, icon: Icon(Icons.add_circle, size: 32,))
        ],
      ),),
    );
  }
}

