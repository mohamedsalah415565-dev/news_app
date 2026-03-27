import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/home/category_details/source/source_widget.dart';
import 'package:news_app/model/source_response.dart';
import 'package:news_app/widget/main_error_widget.dart';
import 'package:news_app/widget/main_loading_widget.dart';

class CategoryDetails extends StatefulWidget {
  const CategoryDetails({super.key});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourceResponse>(
      future: ApiManager.getResources(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          //to do: loading
          return MainLoadingWidget();
        } else if (snapshot.hasError) {
          return MainErrorWidget(
            errorMessage: 'Something went wrong',
            onPressed: () {
              ApiManager.getResources();
              setState(() {});
            },
          );
        }
        //to do : server =>response => success ,error
        if (snapshot.data?.status != 'ok') {
          return MainErrorWidget(
            errorMessage: snapshot.data!.message!,
            onPressed: () {
              ApiManager.getResources();
              setState(() {});
            },
          );
        }
        //to do: response => success
        var sourcesList = snapshot.data?.sources ?? [];
        return SourceWidget(sourceList: sourcesList);
      },
    );
  }
}
