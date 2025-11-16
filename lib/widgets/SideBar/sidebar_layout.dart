import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/screens/business/presentation/business.dart';
import 'package:twogeda/screens/chats/pages/home/chat_home.dart';
import 'package:twogeda/screens/commerce/presentation/commerce/commerce.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/create_a_store.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/sell_an_item.dart';
import 'package:twogeda/screens/connect/connect_page.dart';
import 'package:twogeda/screens/education/education.dart';
import 'package:twogeda/screens/home/homepage.dart';
import 'package:twogeda/screens/profile/profile_screen.dart';
import '../../screens/commerce/presentation/product_detail/add_address.dart';
import '../../screens/commerce/presentation/product_detail/cart.dart';
import '../../screens/commerce/presentation/sell_an_item/create_a_business.dart';
import '../../screens/commerce/presentation/sell_an_item/set_availibility.dart';
import '../../screens/ticketPages/ticket_home/presentation/ticket.dart';
import '../../screens/voting/voting_homepage/voting_homepage.dart';
import 'bloc_navigation/navigation_bloc.dart';
import 'sidebar.dart';

class SideBarLayout extends StatelessWidget {
  const SideBarLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider<NavigationBloc>(
        create: (context) => NavigationBloc(),
        child: Stack(
          children: <Widget>[
            BlocBuilder<NavigationBloc, NavigationStates>(
              builder: (context, state) {
                if (state == NavigationStates.HomeScreenState) {
                  return const HomePage(); // Return your HomeScreen widget here.
                } else if (state == NavigationStates.ProfileScreenState) {
                  return const ProfileScreen(); // Return your ProfileScreen widget here.
                } else if (state == NavigationStates.ConnectScreenState) {
                  return const ConnectScreen(); // Return your ConnectScreen widget here.
                } else if (state == NavigationStates.VotingScreenState) {
                  return const VotingHomepage(); // Return your VotingScreen widget here.
                } else if (state == NavigationStates.TicketPageState) {
                  return const TicketPage();
                } else if (state == NavigationStates.EducationScreenState) {
                  return const EducationScreen();
                }
                // else if (state == NavigationStates.ConnectScreenState) {
                //   return const ConnectWithOtherUsers(); // Return another screen widget here.
                else if (state ==
                    NavigationStates.BusinessDirectoryScreenState) {
                  return const BusinessDirectorycreen();
                }
                // else if (state == NavigationStates.CommerceScreenState) {
                //   return const CommerceDirectoryScreen();
                // }
                //   return const CommerceScreen();
                // }
                else if (state == NavigationStates.ChatScreenState) {
                  return const ChatHome();
                }
                // } else if (state == NavigationStates.ProfileScreenState) {
                //   return const ProfileScreen();
                // }
                // else if (state == NavigationStates.TicketPageState) {
                //   return const TicketPage();
                // }
                // else if (state == NavigationStates.TvScreenState) {
                //   return const TvScreen();
                //  } else if (state == NavigationStates.EducationScreenState) {
                //   return const EducationScreen();
                // } else if (state == NavigationStates.LiveScreenState) {
                //   return const LiveScreen();
                // } else if (state == NavigationStates.StereoScreenState) {
                //   return const StereoScreen();
                // } else if (state == NavigationStates.VotingScreenState) {
                //   return const VotingScreen();
                // }  else if (state == NavigationStates.PostDetailScreenState) {
                //   // return PostDetailsPage();
                // } else if (state == NavigationStates.SearchPageScreenState) {
                //   return const SearchScreen();
                // }else if (state == NavigationStates.WalletPageScreenState) {
                //   return const WalletScreen();
                // }
                // Handle other states or return a default widget.
                return Container();
              },
            ),
            const SideBar(),
          ],
        ),
      ),
    );
  }
}
