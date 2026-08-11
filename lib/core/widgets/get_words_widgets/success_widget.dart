import 'package:flutter/material.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubit.dart';
import 'package:projects/core/model/wordmodel.dart';
import 'package:projects/view/word_details_view.dart';

class SuccessGetWordsWidget extends StatelessWidget {
  const SuccessGetWordsWidget({super.key, required this.words});

  final List<WordModel> words;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        physics: BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 2 / 1.5,
        ),
        itemCount: words.length,
        itemBuilder: (context, index) => InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WordDetailsView(word: words[index]),
            ),
          ).then((value) => ReadDataCubit.get(context).getWords()),
          child: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(words[index].colorCode),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              words[index].text,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
