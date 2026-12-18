import '../../data/models/disc_scores.dart';
import '../../data/models/disc_type.dart';

class StyleProfile {
  const StyleProfile({
    required this.title,
    required this.description,
    required this.tips,
    required this.workingWithYou,
  });

  final String title;
  final String description;
  final List<String> tips;
  final String workingWithYou;
}

abstract final class StyleProfiles {
  static StyleProfile forProfile(DiscProfile profile) {
    final primary = profile.primary;
    return primary == null ? balanced : byType[primary]!;
  }

  static const Map<DiscType, StyleProfile> byType = {
    DiscType.d: StyleProfile(
      title: 'Dominance',
      description:
          'You like to move fast, take ownership and get results. You are '
          'comfortable making tough calls and pushing the team towards a '
          'clear goal.',
      tips: [
        'Share the reason behind quick decisions so others can follow your '
            'thinking.',
        'Ask for input before you set the plan, especially from quieter '
            'teammates.',
        'Use your drive to unblock stuck work, and give credit when the team '
            'delivers.',
      ],
      workingWithYou: 'Be direct, bring options and get to the point quickly.',
    ),
    DiscType.i: StyleProfile(
      title: 'Influence',
      description:
          'You bring energy, ideas and optimism to the team. You build '
          'connections easily and help people feel included and motivated.',
      tips: [
        'Write down decisions and next steps after lively discussions.',
        'Set small checkpoints so good ideas turn into finished work.',
        'Use your people skills to bring different teams together on shared '
            'goals.',
      ],
      workingWithYou:
          'Make room for ideas and conversation, and recognise contributions '
          'openly.',
    ),
    DiscType.s: StyleProfile(
      title: 'Steadiness',
      description:
          'You are dependable, patient and supportive. You help the team stay '
          'calm, keep work on track and make sure no one is left behind.',
      tips: [
        'Speak up early when you disagree. Your view helps the team decide '
            'well.',
        'Ask for clear timelines when plans change, so you can prepare.',
        'Let people know when your plate is full before you take on more.',
      ],
      workingWithYou:
          'Explain changes early, be sincere and give time to adjust.',
    ),
    DiscType.c: StyleProfile(
      title: 'Conscientiousness',
      description:
          'You value accuracy, quality and clear standards. You think things '
          'through carefully and help the team avoid costly mistakes.',
      tips: [
        'Agree on what "good enough" looks like when deadlines are tight.',
        'Share your analysis early so others can benefit from your detail.',
        'Balance careful checking with timely decisions when time is short.',
      ],
      workingWithYou:
          'Give clear expectations, facts and enough time to do things '
          'properly.',
    ),
  };

  static const StyleProfile balanced = StyleProfile(
    title: 'A balanced mix',
    description:
        'Your four scores are very close, so no single style stands out. You '
        'probably adapt how you work to the people and situation in front of '
        'you.',
    tips: [
      'Notice which style you use under pressure and which you use with new '
          'people.',
      'Use your flexibility to bridge colleagues who work in different ways.',
      'Retake the quiz later and go with your first instinct for a clearer '
          'picture.',
    ],
    workingWithYou:
        'Say clearly what you need. You can adapt to many ways of working.',
  );
}
