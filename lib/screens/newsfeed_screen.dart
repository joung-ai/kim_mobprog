import 'package:kim_mobprog/data/posts.dart';
import 'package:kim_mobprog/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Enhancement 1: dynamic posts. One NewsfeedCard is built for each post.
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsfeedCard(
          userName: post.userName,
          profileImagePath: post.profileImagePath,
          postContent: post.postContent,
          date: post.date,
          numOfLikes: post.numOfLikes,
          numOfComments: post.numOfComments,
          numOfShares: post.numOfShares,
          imagePath: post.imagePath,
          hasPlaceholder: post.hasPlaceholder,
        );
      },
    );
  }
}
