import 'package:errorfx/utils/consts/const_vars.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class StoryLoader extends StatelessWidget {
  const StoryLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        itemCount: 4,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Shimmer.fromColors(
            baseColor: Theme.of(context).colorScheme.onPrimary.withAlpha(150),
            highlightColor: Theme.of(context).colorScheme.onPrimary.withAlpha(100),
            child:  Container(
              width: 100,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              padding: const EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                borderRadius: Constants.BORDER_RADIUS_20,
                color: Theme.of(context).colorScheme.tertiary,
              ),
              child: Stack(
                children: [
                ],
              ),
            ),

        ),
      ),
    );
  }
}

class PropertyLoader extends StatelessWidget {
  const PropertyLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: double.infinity,
      child: ListView.builder(
        itemCount: 2,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Shimmer.fromColors(
            baseColor: Theme.of(context).colorScheme.onPrimary.withAlpha(150),
            highlightColor: Theme.of(context).colorScheme.onPrimary.withAlpha(100),
            child:  Container(
              width: 300,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              padding: const EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                borderRadius: Constants.BORDER_RADIUS_20,
                color: Theme.of(context).colorScheme.tertiary,
              ),
              child: Stack(
                children: [
                ],
              ),
            ),

        ),
      ),
    );
  }
}

class VerticalPropertyLoader extends StatelessWidget {
  const VerticalPropertyLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: double.infinity,
      child: ListView.builder(
        itemCount: 4,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) => Shimmer.fromColors(
            baseColor: Theme.of(context).colorScheme.onPrimary.withAlpha(150),
            highlightColor: Theme.of(context).colorScheme.onPrimary.withAlpha(100),
            child:  Container(
              height: 300,
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              padding: const EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                borderRadius: Constants.BORDER_RADIUS_20,
                color: Theme.of(context).colorScheme.tertiary,
              ),
              child: Stack(
                children: [
                ],
              ),
            ),

        ),
      ),
    );
  }
}

class ProjectLoader extends StatelessWidget {
  const ProjectLoader({super.key, required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Shimmer.fromColors(
        baseColor: Theme.of(context).colorScheme.onPrimary.withAlpha(200),
        highlightColor: Theme.of(context).colorScheme.onPrimary.withAlpha(100),
        child:  Container(
          width: 100,
          margin: const EdgeInsets.symmetric(horizontal: 4.0),
          padding: const EdgeInsets.all(5.0),
          decoration: BoxDecoration(
            borderRadius: Constants.BORDER_RADIUS_20,
            color: Theme.of(context).colorScheme.tertiary,
          ),
          child: Stack(
            children: [
            ],
          ),
        ),
      ),
    );
  }
}

