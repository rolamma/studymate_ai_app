import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../viewmodel/cubits/ai_cubit.dart';

class AIResultView extends StatelessWidget {
  const AIResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: BlocBuilder<AICubit, AIState>(
        builder: (context, state) {
          if (state is AILoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is AISuccess) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(state.result),
                  ),
                ),
              ),
            );
          }

          if (state is AIError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}
