# kim_mobprog

A simple Facebook newsfeed made with Flutter.

## Lab Activity 1: discussion

**How did I add the Image to newsfeed_card.dart and make it show only when a post has an image?**

I made a widget called PostImage that shows a picture using Image.asset.

Each post can have an imagePath. If the post has an imagePath, the picture is shown. If the post has no imagePath, no picture is shown and only the text appears.

## Enhancements

1. Image widget: PostImage shows the picture of the post.
2. Avatar: UserAvatar shows the profile picture of the user, or the first letter of the name if there is no picture.
3. Like and Comment buttons: PostActionButton is one widget used for the Like, Comment and Share buttons.

-------------------------------------

## Lab Activity 2: discussion

**How did I make the posts and notifications efficiently?**

I put all the posts in one list in posts.dart, and all the notifications in one list in notifications.dart. The screens use ListView.builder, which makes one card for each item in the list. To add a new post, I only add one item to the list.

The 20 notifications are made with List.generate. It mixes the names from the posts with a few actions like liked your post or shared your post, so I did not have to type each notification one by one.

**How did I do the enhancements?**

1. Dynamic post: each post has its own number of likes, comments and shares, its own date, and it can have a picture, a placeholder, or nothing.
2. Dynamic AppBar title: the title changes when I go to another page, like Notifications or Profile.
3. More BottomNavigationBarItem: I added a Profile item with its own page.
4. App name: I changed the app name to kwentuhan.
5. Color palette: I changed the colors in constants.dart to the Uxintace purple and pink palette.

**Challenges and how I fixed them**

- every post needed a date. I saved a real date for each post and made a formatDate function that shows text like 2 hours ago or November 28.
- Picture, placeholder or none: I used if and else inside the card, so it shows the picture first, then the placeholder, and nothing if the post has neither.
- the pages and the titles must be in the same order as the bottom items, or the wrong page shows. I kept them in the same order.
- Long notification text pushed the icon off the screen. I fixed it by putting the text inside Expanded.

----------------------------------------------------
