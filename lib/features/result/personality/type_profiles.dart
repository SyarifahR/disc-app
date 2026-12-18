import '../style_profiles.dart';

abstract final class TypeProfiles {
  static StyleProfile forCode(String code) {
    final profile = byCode[code];
    if (profile == null) {
      throw ArgumentError.value(code, 'code', 'Unknown personality type');
    }
    return profile;
  }

  static const Map<String, StyleProfile> byCode = {
    'ISTJ': StyleProfile(
      title: 'Steady Organiser',
      description:
          'You are reliable, thorough and calm under pressure. You like clear '
          'standards, keep your promises and make sure the work is done '
          'properly.',
      tips: [
        'Explain the reasons behind your standards so others buy into them.',
        'Leave a little room in plans for changes you cannot predict.',
        'Share progress early, not only when the work is finished.',
      ],
      workingWithYou:
          'Give clear expectations, stick to agreements and back ideas with '
          'facts.',
    ),
    'ISFJ': StyleProfile(
      title: 'Caring Helper',
      description:
          'You are kind, dependable and quietly hard-working. You remember '
          'the details that matter to people and make sure everyone has what '
          'they need.',
      tips: [
        'Say no sometimes, so helping others does not crowd out your own work.',
        'Speak up about your ideas, not only about how to support others.',
        'Ask for recognition when you have carried a heavy load.',
      ],
      workingWithYou:
          'Notice and thank your effort, and give changes with plenty of '
          'notice.',
    ),
    'INFJ': StyleProfile(
      title: 'Thoughtful Visionary',
      description:
          'You are insightful, caring and guided by strong values. You see '
          'where people and projects could grow and work quietly towards '
          'that bigger picture.',
      tips: [
        'Turn your long-term ideas into small, visible next steps.',
        'Share your thinking earlier, before it feels fully formed.',
        'Protect your energy by planning quiet time between busy days.',
      ],
      workingWithYou:
          'Connect the work to a meaningful purpose and give honest, kind '
          'feedback.',
    ),
    'INTJ': StyleProfile(
      title: 'Strategic Planner',
      description:
          'You are independent, analytical and focused on long-term goals. '
          'You enjoy building smart systems and improving how things work.',
      tips: [
        'Bring others along by explaining your plan in simple steps.',
        'Ask for feedback early so good ideas are not blocked later.',
        'Remember to recognise people as well as results.',
      ],
      workingWithYou:
          'Bring well-reasoned ideas, respect focus time and avoid needless '
          'meetings.',
    ),
    'ISTP': StyleProfile(
      title: 'Practical Problem-Solver',
      description:
          'You are calm, hands-on and good in a crisis. You like to work out '
          'how things work and fix problems in the simplest way.',
      tips: [
        'Write down how you solved a problem so others can learn from it.',
        'Share updates even when you prefer to just get on with the job.',
        'Take part in planning, not only in fixing things later.',
      ],
      workingWithYou:
          'Give freedom in how the work gets done and keep instructions '
          'short.',
    ),
    'ISFP': StyleProfile(
      title: 'Gentle Creator',
      description:
          'You are warm, flexible and true to your values. You bring care '
          'and a personal touch to your work and prefer to lead by example.',
      tips: [
        'Share your ideas openly, they are often better than you think.',
        'Break big projects into steps with simple deadlines.',
        'Raise concerns early instead of waiting for them to grow.',
      ],
      workingWithYou:
          'Give a friendly, low-pressure space and room to work in your own '
          'way.',
    ),
    'INFP': StyleProfile(
      title: 'Values-Driven Idealist',
      description:
          'You are thoughtful, creative and guided by what feels right. You '
          'care about meaningful work and helping people reach their '
          'potential.',
      tips: [
        'Link your ideals to practical goals the team can measure.',
        'Treat feedback on your work as separate from feedback on you.',
        'Set small deadlines to keep big ideas moving.',
      ],
      workingWithYou:
          'Show how the work makes a difference and give gentle, personal '
          'feedback.',
    ),
    'INTP': StyleProfile(
      title: 'Curious Analyst',
      description:
          'You are logical, curious and love to understand how things work. '
          'You spot gaps in ideas and enjoy solving complex problems.',
      tips: [
        'Decide when an answer is good enough so work can move forward.',
        'Explain complex ideas with simple examples.',
        'Check in with people, not only with the problem.',
      ],
      workingWithYou:
          'Bring interesting problems, allow time to think and welcome '
          'questions.',
    ),
    'ESTP': StyleProfile(
      title: 'Hands-On Doer',
      description:
          'You are energetic, practical and quick to act. You enjoy solving '
          'problems on the spot and keep the team moving.',
      tips: [
        'Pause to think about long-term effects before you act.',
        'Follow through on the less exciting parts of a project.',
        'Ask quieter teammates for their view before deciding.',
      ],
      workingWithYou:
          'Keep things moving, be direct and give real problems to solve.',
    ),
    'ESFP': StyleProfile(
      title: 'Lively Encourager',
      description:
          'You are friendly, fun and full of energy. You bring people '
          'together, lift the mood and make work feel enjoyable.',
      tips: [
        'Plan ahead for deadlines so they do not sneak up on you.',
        'Balance team fun with focused time for detailed tasks.',
        'Take tough feedback as a chance to grow, not as a personal attack.',
      ],
      workingWithYou:
          'Keep things friendly and active, and celebrate wins together.',
    ),
    'ENFP': StyleProfile(
      title: 'Enthusiastic Explorer',
      description:
          'You are curious, warm and full of ideas. You spot possibilities '
          'everywhere and inspire others to try something new.',
      tips: [
        'Pick your top ideas and finish them before starting new ones.',
        'Use simple checklists to keep track of details.',
        'Build in follow-up time after kick-off meetings.',
      ],
      workingWithYou:
          'Make room for new ideas and give freedom with gentle structure.',
    ),
    'ENTP': StyleProfile(
      title: 'Inventive Challenger',
      description:
          'You are quick-thinking, bold and love a good debate. You question '
          'old ways of working and come up with fresh solutions.',
      tips: [
        'Check that debates feel useful to others, not only to you.',
        'Hand ideas over with clear next steps so they get done.',
        'Notice when the team needs support more than new ideas.',
      ],
      workingWithYou:
          'Welcome challenge, discuss ideas openly and avoid needless '
          'routine.',
    ),
    'ESTJ': StyleProfile(
      title: 'Structured Leader',
      description:
          'You are organised, decisive and practical. You set clear goals, '
          'take charge and make sure things get done on time.',
      tips: [
        'Ask for other views before you lock in a plan.',
        'Allow some flexibility when people work in different ways.',
        'Recognise effort as well as results.',
      ],
      workingWithYou:
          'Be prepared, keep to deadlines and give clear, factual updates.',
    ),
    'ESFJ': StyleProfile(
      title: 'Warm Coordinator',
      description:
          'You are sociable, caring and organised. You keep the team '
          'connected and make sure everyone feels included and supported.',
      tips: [
        'Remember that disagreement can be healthy for the team.',
        'Look after your own workload as well as others\'.',
        'Use facts alongside feelings when making tough calls.',
      ],
      workingWithYou:
          'Be friendly, show appreciation and keep plans clear and shared.',
    ),
    'ENFJ': StyleProfile(
      title: 'Inspiring Mentor',
      description:
          'You are warm, encouraging and good at bringing people together. '
          'You enjoy helping others grow and rallying the team around shared '
          'goals.',
      tips: [
        'Let others take the lead sometimes, so they grow too.',
        'Set limits so you do not take on everyone\'s problems.',
        'Check the facts as well as the feeling before deciding.',
      ],
      workingWithYou:
          'Share goals openly, give honest feedback and work as a team.',
    ),
    'ENTJ': StyleProfile(
      title: 'Big-Picture Leader',
      description:
          'You are confident, strategic and driven. You see where things '
          'should go and organise people and plans to get there.',
      tips: [
        'Slow down to listen before you push ahead.',
        'Share the reasons behind decisions to build trust.',
        'Give space for others to try their own approach.',
      ],
      workingWithYou:
          'Be direct, bring solutions and show how ideas meet the goal.',
    ),
  };
}
