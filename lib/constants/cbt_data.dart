const Map<String, Map<String, dynamic>> cbtBranchingQuestions = {
  // --- INTENSE NEGATIVE MOODS ---
  'Very Sad': {
    'question': "It's brave to explore this. Let's sit with it gently. What's at the core of this deep sadness?",
    'answers': [
      {
        'text': "I feel completely hopeless, like nothing will ever get better.",
        'follow_up': {
          'question': "That feeling of hopelessness can be all-consuming. How is it showing up for you?",
          'answers': [
            {'text': "It's hard to find the motivation to do anything. (Low Energy)"},
            {'text': "I'm withdrawing from people I care about. (Isolation)"},
            {'text': "I can't see a positive future for myself at all. (Fortune Telling)"},
            {'text': "It feels like a heavy, dark cloud over everything. (Pervasive Mood)"},
          ]
        }
      },
      {
        'text': "I feel like a total failure or that I'm fundamentally flawed.",
        'follow_up': {
          'question': "That's a very harsh judgment on yourself. Does it feel as though...",
          'answers': [
            {'text': "A single mistake makes you your entire identity? (Labeling)"},
            {'text': "If you're not perfect, then you are worthless? (All-or-Nothing Thinking)"},
            {'text': "You're focusing only on this flaw, ignoring your strengths? (Mental Filter)"},
            {'text': "You just 'feel' like a failure, so it must be true? (Emotional Reasoning)"},
          ]
        }
      },
      {
        'text': "I'm grieving a significant loss and the pain is overwhelming.",
        'follow_up': {
          'question': "Grief is a powerful and personal journey. What does your heart need most right now?",
          'answers': [
            {'text': "Permission to just feel this sadness without judgment."},
            {'text': "A reminder that it's okay to not be okay."},
            {'text': "To know that this intense pain won't last forever."},
            {'text': "A moment to simply honor what I've lost."},
          ]
        }
      },
      {
        'text': "I feel empty and disconnected from everything and everyone.",
        'follow_up': {
            'question': "That sense of emptiness is a heavy weight. What does 'disconnected' mean for you today?",
            'answers': [
                {'text': "My emotions feel numb, neither good nor bad."},
                {'text': "I feel like I'm watching my life from the outside."},
                {'text': "I don't feel a real bond with the people around me."},
                {'text': "Activities that used to bring me joy now feel meaningless."},
            ]
        }
      },
    ]
  },
  'Angry': {
    'question': "Anger often points to something important. What is the focus of yours?",
    'answers': [
      {
        'text': "I feel I've been wronged or treated unfairly.",
        'follow_up': {
          'question': "When you think about this injustice, what's the most frustrating part?",
          'answers': [
            {'text': "They are entirely at fault for how I feel. (Blaming)"},
            {'text': "They absolutely 'should have' acted differently. ('Should' Statements)"},
            {'text': "I feel personally attacked and disrespected. (Personalization)"},
            {'text': "I'm assuming they had negative intentions. (Mind Reading)"},
          ]
        }
      },
      {
        'text': "I'm frustrated and disappointed with my own actions or mistakes.",
        'follow_up': {
          'question': "It's tough to be our own critic. Are you perhaps...",
          'answers': [
            {'text': "Blowing the mistake far out of proportion? (Magnification)"},
            {'text': "Holding yourself to an impossibly high standard? ('Should' Statements)"},
            {'text': "Letting this one error erase all your progress? (Discounting the Positive)"},
            {'text': "Convinced this mistake defines you as a person? (Labeling)"},
          ]
        }
      },
      {
        'text': "Things are out of my control and it's infuriating.",
        'follow_up': {
          'question': "That feeling of powerlessness is difficult. Where could you find a small sense of control?",
          'answers': [
            {'text': "In my own breathing and immediate reaction."},
            {'text': "By focusing on one small task I can actually complete."},
            {'text': "By accepting what I cannot change, even if it's hard."},
            {'text': "By clearly stating my needs or boundaries to others."},
          ]
        }
      },
      {
        'text': "I feel overwhelmed and everything is getting on my nerves.",
        'follow_up': {
            'question': "That sounds exhausting. Is this irritability coming from...",
            'answers': [
                {'text': "Feeling physically tired or unwell?"},
                {'text': "Having too many demands on my time and energy?"},
                {'text': "Feeling unheard or unappreciated?"},
                {'text': "Worrying about something I can't solve right now?"},
            ]
        }
      },
    ]
  },

  // --- MILD & COMPLEX NEGATIVE MOODS ---
  'Sad': {
    'question': "It's okay to sit with this sadness for a moment. What does it feel connected to?",
    'answers': [
      {
        'text': "I'm disappointed because something didn't work out as I'd hoped.",
        'follow_up': {
          'question': "Disappointment is completely valid. Is your mind tending to...",
          'answers': [
            {'text': "Focus only on what went wrong, ignoring any good parts? (Mental Filter)"},
            {'text': "Assume this means things will always go wrong? (Overgeneralization)"},
            {'text': "Blame yourself entirely for the outcome? (Personalization)"},
            {'text': "Believe this feeling of disappointment will never end? (Emotional Reasoning)"},
          ]
        }
      },
      {
        'text': "I feel lonely and disconnected from others.",
        'follow_up': {
          'question': "That feeling of distance is hard. Is the thought that...",
          'answers': [
            {'text': "You assume others don't want you around? (Mind Reading)"},
            {'text': "You believe no one truly understands you? (Overgeneralization)"},
            {'text': "You feel there's something wrong with you that causes it? (Personalization)"},
            {'text': "You're waiting for others to reach out first?"},
          ]
        }
      },
      {
        'text': "I'm just feeling a general sense of melancholy without a clear reason.",
        'follow_up': {
            'question': "Sometimes it's like that. If you had to guess, is it more of a...",
            'answers': [
                {'text': "Physical feeling, like tiredness or low energy?"},
                {'text': "Vague worry about the future?"},
                {'text': "Lingering feeling from a dream or recent event?"},
                {'text': "Sense of boredom or lack of purpose?"},
            ]
        }
      },
      {
        'text': "I'm missing someone or something from the past.",
        'follow_up': {
            'question': "Missing things is a sign they mattered. What are you feeling most?",
            'answers': [
                {'text': "Gratitude for the happy memories."},
                {'text': "Sadness that things have changed."},
                {'text': "A wish to turn back time."},
                {'text': "A mix of both happiness and sadness."},
            ]
        }
      },
    ]
  },
  'Anxious': {
    'question': "Anxiety can feel very powerful. Let's gently explore it. What is it focused on right now?",
    'answers': [
        {
            'text': "I'm worried about something in the future.",
            'follow_up': {
                'question': "Future worries are common. Does it feel like you're...",
                'answers': [
                    {'text': "Imagining the worst possible outcome? (Catastrophizing)"},
                    {'text': "Getting stuck in 'what if...' scenarios? (Hypothetical Worry)"},
                    {'text': "Worried about what other people might think? (Fear of Judgment)"},
                    {'text': "Feeling that you just won't be able to cope?"},
                ]
            }
        },
        {
            'text': "I'm overthinking something that happened in the past.",
            'follow_up': {
                'question': "It's easy to get stuck replaying events. Are you...",
                'answers': [
                    {'text': "Focusing on what you 'should have' done differently? ('Should' Statements)"},
                    {'text': "Blaming yourself entirely for how things turned out? (Personalization)"},
                    {'text': "Cringing at an embarrassing or awkward moment?"},
                    {'text': "Worried that you might have upset someone?"},
                ]
            }
        },
        {
            'text': "It's more of a physical feeling in my body.",
            'follow_up': {
                'question': "Anxiety often shows up physically. What do you notice?",
                'answers': [
                    {'text': "A racing heart or a tight feeling in my chest."},
                    {'text': "Feeling restless and unable to sit still."},
                    {'text': "Shallow breathing or feeling out of breath."},
                    {'text': "Tension in my shoulders, neck, or jaw."},
                ]
            }
        },
        {'text': "I feel a general sense of dread, but I don't know why."},
    ]
  },
  'Unhappy': {
      'question': "I'm sorry you're feeling this way. What seems to be contributing to it?",
      'answers': [
          {
              'text': "I'm comparing myself or my life to others.",
              'follow_up': {
                  'question': "Comparison can be a trap. Does it lead you to...",
                  'answers': [
                      {'text': "Ignore your own progress and successes? (Discounting the Positive)"},
                      {'text': "Feel like everyone else has it figured out? (Mind Reading)"},
                      {'text': "Focus on what you lack rather than what you have? (Mental Filter)"},
                      {'text': "Feel a sense of unfairness about life? ('Should' Statements)"},
                  ]
              }
          },
          {
              'text': "My expectations for the day (or myself) weren't met.",
              'follow_up': {
                  'question': "This often comes from rules we set for ourselves. Does it sound like...",
                  'answers': [
                      {'text': "You're focused on how things 'should' have been? ('Should' Statements)"},
                      {'text': "You feel that because you feel bad, the situation is bad? (Emotional Reasoning)"},
                      {'text': "You're seeing the outcome as a total failure? (All-or-Nothing Thinking)"},
                      {'text': "You're taking all the responsibility for the outcome? (Personalization)"},
                  ]
              }
          },
          {'text': "I'm just feeling bored, stuck, and dissatisfied with my routine."},
          {'text': "I feel unheard or underappreciated by those around me."},
      ]
  },
  'Overwhelmed': {
    'question': "Feeling overwhelmed is a sign you're carrying a lot. What's the main source of this pressure?",
    'answers': [
      {
        'text': "I have too many tasks and responsibilities.",
        'follow_up': {
          'question': "When you think about all these tasks, what feels most daunting?",
          'answers': [
            {'text': "The sheer number of things on my to-do list."},
            {'text': "The deadlines feel impossible to meet."},
            {'text': "I don't even know where to begin."},
            {'text': "I'm worried I'll fail at all of them. (Catastrophizing)"},
          ]
        }
      },
      {
        'text': "It's more of an emotional weight.",
        'follow_up': {
          'question': "Emotional weight can be the heaviest. Does it feel like you are...",
          'answers': [
            {'text': "Trying to manage everyone else's feelings and needs?"},
            {'text': "Absorbing the stress of a situation or another person?"},
            {'text': "Feeling pressure to be 'okay' when you're really not?"},
            {'text': "Processing too much negative information (news, social media)?"},
          ]
        }
      },
      {'text': "I have to make too many important decisions right now."},
      {'text': "My physical space feels chaotic and cluttered."},
    ]
  },
  'Tired': {
    'question': "It's important to listen to your body. What kind of tired are you feeling?",
    'answers': [
      {'text': "Physically exhausted, like I need deep sleep."},
      {'text': "Emotionally drained, from social or mental effort."},
      {'text': "Mentally foggy, finding it hard to concentrate."},
      {'text': "Unmotivated and sluggish, like I'm running on empty."},
    ]
  },

  // --- NEUTRAL MOOD ---
  'Neutral': {
    'question': "Neutral can mean many things. Which word feels closest to you right now?",
    'answers': [
      {'text': "Calm. I'm feeling peaceful and not troubled."},
      {'text': "Observant. I'm just taking things in without strong feelings."},
      {'text': "Content. Things are okay as they are, nothing more, nothing less."},
      {'text': "Just okay. Not good, not bad, just existing."},
    ]
  },

  // --- POSITIVE MOODS ---
  'Relaxed': {
    'question': "It's valuable to feel relaxed. What is helping you feel at peace?",
    'answers': [
      {'text': "My physical environment is calm and soothing."},
      {'text': "I've let go of a worry or completed a stressful task."},
      {'text': "I'm not placing any pressure or expectations on myself right now."},
      {'text': "I'm engaging in a calming activity or hobby I love."},
    ]
  },
  'Good': {
      'question': "It's great to hear you're feeling good. Let's appreciate that. What's the source of this feeling?",
      'answers': [
          {
              'text': "I accomplished something I set out to do.",
              'follow_up': {
                  'question': "That's a fantastic feeling. What does this accomplishment reflect about you?",
                  'answers': [
                      {'text': "My dedication and persistence."},
                      {'text': "My ability to solve problems."},
                      {'text': "My skill in a particular area."},
                      {'text': "My commitment to my goals."},
                  ]
              }
          },
          {
              'text': "I had a pleasant, positive interaction with someone.",
              'follow_up': {
                  'question': "Those moments are so important. What made it positive?",
                  'answers': [
                      {'text': "I felt seen and understood."},
                      {'text': "We shared a laugh or a smile."},
                      {'text': "They showed me kindness or appreciation."},
                      {'text': "It was just a simple, easy-going conversation."},
                  ]
              }
          },
          {'text': "I'm enjoying a simple, quiet moment of peace."},
          {'text': "I just feel healthy and comfortable in my body today."},
      ]
  },
   'Hopeful': {
    'question': "Hope is a powerful and uplifting feeling. What is this hope focused on?",
    'answers': [
      {'text': "A positive outcome for a specific situation."},
      {'text': "My own ability to learn, grow, and overcome challenges."},
      {'text': "The kindness and potential of other people."},
      {'text': "A general belief that good things are on the way."},
    ]
  },
  'Happy': {
    'question': "Wonderful! Let's embrace this happiness. What's the main source of this joy?",
    'answers': [
      {
        'text': "A sense of connection with people I care about.",
        'follow_up': {
          'question': "That's the best feeling. How can you savor that connection right now?",
          'answers': [
            {'text': "Send a quick message expressing gratitude."},
            {'text': "Look at a photo that reminds me of them."},
            {'text': "Simply enjoy the warm memory for a moment."},
            {'text': "Plan another get-together soon."},
          ]
        }
      },
      {
        'text': "Feeling proud of something I accomplished.",
        'follow_up': {
          'question': "You deserve to feel proud. What does this accomplishment say about you?",
          'answers': [
            {'text': "That I am capable and resilient."},
            {'text': "That my hard work paid off."},
            {'text': "That I can learn and grow from challenges."},
            {'text': "That I have valuable skills to offer."},
          ]
        }
      },
      {'text': "I'm feeling genuinely optimistic and hopeful about the future."},
      {'text': "I'm simply enjoying the present moment for what it is."},
    ]
  },
  'Grateful': {
    'question': "What a wonderful feeling to have. What is sparking this sense of gratitude?",
    'answers': [
      {
        'text': "A person in my life.",
        'follow_up': {
          'question': "What is it about them that you're grateful for?",
          'answers': [
            {'text': "Their unwavering kindness and support."},
            {'text': "A specific memory we share that makes me smile."},
            {'text': "Just their wonderful presence in my life."},
            {'text': "Something they taught me that changed my perspective."},
          ]
        }
      },
      {'text': "A recent experience or an opportunity I was given."},
      {'text': "Something simple in my life that I often take for granted."},
      {'text': "A personal strength or something I appreciate about myself."},
    ]
  },
  'Excited': {
      'question': "Excitement is a fantastic energy! What are you feeling enthusiastic about?",
      'answers': [
          {'text': "An upcoming event, trip, or celebration."},
          {'text': "A new idea or a creative project I'm starting."},
          {'text': "The potential of what the day (or week) might bring."},
          {'text': "Learning something new or starting a new challenge."},
      ]
  },
};