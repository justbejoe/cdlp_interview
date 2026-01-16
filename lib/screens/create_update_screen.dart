import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/item_model.dart';
import '../blocs/item_bloc.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_input_field.dart';

class CreateUpdateScreen extends StatefulWidget {
  final Item? item;

  const CreateUpdateScreen({super.key, this.item});

  @override
  State<CreateUpdateScreen> createState() => _CreateUpdateScreenState();
}

class _CreateUpdateScreenState extends State<CreateUpdateScreen> {
  late TextEditingController titleController;
  late TextEditingController descController;
  late TextEditingController categoryController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.item?.title);
    descController = TextEditingController(text: widget.item?.description);
    categoryController = TextEditingController(text: widget.item?.category);
  }

  void submit() {
    final item = Item(
      id: widget.item?.id ?? DateTime.now().millisecondsSinceEpoch,
      title: titleController.text,
      description: descController.text,
      category: categoryController.text,
      date: DateTime.now(),
    );

    if (widget.item == null) {
      context.read<ItemBloc>().add(CreateItem(item));
    } else {
      context.read<ItemBloc>().add(UpdateItem(item));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item == null ? 'Create Item' : 'Update Item'),
      ),
      body: BlocListener<ItemBloc, ItemState>(
        listener: (context, state) {
          if (state is ItemSuccess) {
            Navigator.pop(context, true);
          }
          if (state is ItemFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CustomInputField(controller: titleController, hintText: 'Title'),
              const SizedBox(height: 12),
              CustomInputField(
                controller: descController,
                hintText: 'Description',
              ),
              const SizedBox(height: 12),
              CustomInputField(
                controller: categoryController,
                hintText: 'Category',
              ),
              const SizedBox(height: 20),
              BlocBuilder<ItemBloc, ItemState>(
                builder: (context, state) {
                  if (state is ItemLoading) {
                    return const CircularProgressIndicator();
                  }
                  return CustomButton(text: 'Save', onPressed: submit);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
