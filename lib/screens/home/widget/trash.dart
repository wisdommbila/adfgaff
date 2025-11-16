// GestureDetector(
// onTap: () {
// Navigator.of(context).push(
// MaterialPageRoute(
// builder: (_) => const ViewFeed(),
// ),
// );
// },
// child: postCard(
// context,
// 'Abdulhaq Abubakar',
// 'developer',
// '30 Minutes ago',
// postText,
// ),
// ),
// const SizedBox(
// height: 15,
// ),
// //music card
// SizedBox(
// height: size.height * 0.21,
// child: ListView.builder(
// scrollDirection: Axis.horizontal,
// itemBuilder: (_, index) {
// return Padding(
// padding: const EdgeInsets.only(right: 10),
// child: musicPoster(context),
// );
// }),
// ),
// const SizedBox(
// height: 15,
// ),
// //ticket cards
// Container(
// padding: const EdgeInsets.all(5),
// color: const Color.fromARGB(255, 245, 245, 245),
// height: size.height * 0.32,
// child: ListView.builder(
// scrollDirection: Axis.horizontal,
// itemBuilder: (_, index) {
// return Padding(
// padding: const EdgeInsets.only(right: 10),
// child: ticketCard(context),
// );
// }),
// ),
// const SizedBox(
// height: 15,
// ),
// //Movies cards
// myText('Trending movies', Colors.black, 16, FontWeight.bold,
// TextAlign.start),
// Container(
// padding: const EdgeInsets.all(5),
// height: size.height * 0.35,
// child: CarouselSlider(
// items: [
// movieCard(context),
// movieCard(context),
// movieCard(context),
// movieCard(context),
// ],
// carouselController: buttonCarouselController,
// options: CarouselOptions(
// autoPlay: true,
// enlargeCenterPage: true,
// viewportFraction: 0.6,
// aspectRatio: 0.2,
// initialPage: 0,
// enlargeFactor: 0.19,
// ),
// ),
// ),
// const SizedBox(
// height: 15,
// ),
// SizedBox(
// height: size.height,
// child: FutureBuilder(
// future: PostService().fetchPosts(),
// builder: (_, snapshot) {
// if (snapshot.hasData) {
// return ListView.builder(
// // physics: const NeverScrollableScrollPhysics(),
// itemCount: snapshot.data!.length,
// itemBuilder: (_, index) {
// var data = snapshot.data![index];
// return postCard(
// context,
// data.user!.username.toString(),
// data.user!.bio ?? '',
// '30 Minutes ago',
// postText);
// });
// } else if (snapshot.hasError) {
// return Center(
// child:
// Text('Error ${snapshot.hasError.toString()}'),
// );
// } else {
// return const Center(
// child: CircularProgressIndicator(),
// );
// }
// }),
// )
