import 'package:flutter/material.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/top_estates_agent_screen.dart';
import 'package:real_estate/features/presentation/widgets/custom_cards/build_estates_cards.dart';

import '../../agents/agents_details_screen.dart';

Widget buildTopEstateAgentCard(BuildContext context) => SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  physics: BouncingScrollPhysics(),
  child: Row(
    children:
        agents
            .map(
              (e) => GestureDetector(
                onTap: () => RouteTransitionAnimation.navToWithRTL(context, AgentDetailScreen(agent: e)),
                child: EstatesCards.primaryAvatar(name: e.name, image: e.imageUrl),
              ),
            )
            .toList(),
  ),
);
