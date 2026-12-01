import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_assets.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';

class SearchWidget extends StatefulWidget {
  final ValueChanged<String> onChanged;

  const SearchWidget({super.key, required this.onChanged});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: (text) {
        widget.onChanged(text);
        setState(() {}); // to show or hide the clear button
      },
      textInputAction: TextInputAction.search,
      style: AppStyles.bold20White,
      cursorColor: AppColors.primaryColor,
      decoration: InputDecoration(
        enabledBorder: _builtDecorationBorder(),
        focusedBorder: _builtDecorationBorder(),
        hintText: 'Sura Name',
        hintStyle: AppStyles.bold16White,
        prefixIcon: Image.asset(AppAssets.iconSearch),
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                onPressed: () {
                  controller.clear();
                  widget.onChanged('');
                  setState(() {});
                },
                icon: Icon(Icons.clear, color: AppColors.primaryColor),
              ),
      ),
    );
  }

  OutlineInputBorder _builtDecorationBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(width: 2, color: AppColors.primaryColor),
    );
  }
}
