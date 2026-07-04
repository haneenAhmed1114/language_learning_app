import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../../models/phrases_model.dart';


class PhraseItem extends StatelessWidget {
  PhraseItem({
    super.key,
    required this.phrase,
    required this.color,
  });

  final PhraseModel phrase;
  final Color color;
  final AudioPlayer player = AudioPlayer();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phrase.jpName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                Text(
                  phrase.enName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () async {
              await player.play(AssetSource(phrase.sound));
            },
            icon: const Icon(
              Icons.play_arrow,
              color: Colors.white,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}
