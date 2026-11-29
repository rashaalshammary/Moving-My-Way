import '../../models/enums.dart';
import '../../models/practice_playlist.dart';
import '../../models/videoclip.dart';

class MockData {
  const MockData._();

  static const VideoClip outdoorBridgeFlow = VideoClip(
    id: 'outdoor-bridge-flow',
    title: 'Outdoor Bridge Flow',
    description:
        'A gentle outdoor bridge flow for hips, spine and lower back mobility.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/outdoor_bridge_flow.mp4',
    thumbnailAssetPath: 'assets/images/outdoor_bridge_flow.jpg',
    duration: Duration(seconds: 34),
    bodyRegions: [
      BodyRegion.hips,
      BodyRegion.spine,
      BodyRegion.lowerBack,
      BodyRegion.wholeBody,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip supineCoreKneeFold = VideoClip(
    id: 'supine-core-knee-fold',
    title: 'Supine Core Knee Fold',
    description:
        'A calm supine movement for waist, hips and lower back control.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/supine_core_knee_fold.mp4',
    thumbnailAssetPath: 'assets/images/supine_core_knee_fold.jpg',
    duration: Duration(seconds: 29),
    bodyRegions: [
      BodyRegion.waist,
      BodyRegion.hips,
      BodyRegion.lowerBack,
      BodyRegion.lowerThighs,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip supineLegHug = VideoClip(
    id: 'supine-leg-hug',
    title: 'Supine Leg Hug',
    description:
        'A soft lying stretch for hips, thighs and lower back release.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/supine_leg_hug.mp4',
    thumbnailAssetPath: 'assets/images/supine_leg_hug.jpg',
    duration: Duration(seconds: 18),
    bodyRegions: [
      BodyRegion.hips,
      BodyRegion.lowerBack,
      BodyRegion.upperThighs,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip supineArmChestOpener = VideoClip(
    id: 'supine-arm-chest-opener',
    title: 'Supine Chest Opener',
    description:
        'A lying chest and shoulder opener with a relaxed breathing rhythm.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/supine_arm_chest_opener.mp4',
    thumbnailAssetPath: 'assets/images/supine_arm_chest_opener.jpg',
    duration: Duration(seconds: 36),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.chest,
      BodyRegion.shoulders,
      BodyRegion.spine,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip seatedKneeHug = VideoClip(
    id: 'seated-knee-hug',
    title: 'Seated Knee Hug',
    description:
        'A seated fold variation for hips, thighs and lower back comfort.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/seated_knee_hug.mp4',
    thumbnailAssetPath: 'assets/images/seated_knee_hug.jpg',
    duration: Duration(seconds: 23),
    bodyRegions: [
      BodyRegion.hips,
      BodyRegion.lowerBack,
      BodyRegion.upperThighs,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip beachChildsPose = VideoClip(
    id: 'beach-childs-pose',
    title: 'Beach Child’s Pose',
    description:
        'A relaxing child’s pose for spine, shoulders, hips and lower back.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/beach_childs_pose.mp4',
    thumbnailAssetPath: 'assets/images/beach_childs_pose.jpg',
    duration: Duration(seconds: 13),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.spine,
      BodyRegion.lowerBack,
      BodyRegion.hips,
      BodyRegion.shoulders,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip standingQuadBalance = VideoClip(
    id: 'standing-quad-balance',
    title: 'Standing Quad Balance',
    description:
        'A standing quad stretch with balance focus for thighs, knees and ankles.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/standing_quad_balance.mp4',
    thumbnailAssetPath: 'assets/images/standing_quad_balance.jpg',
    duration: Duration(seconds: 9),
    bodyRegions: [
      BodyRegion.upperThighs,
      BodyRegion.knees,
      BodyRegion.ankles,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip lowLungeSideReach = VideoClip(
    id: 'low-lunge-side-reach',
    title: 'Low Lunge Side Reach',
    description:
        'A low lunge with side reach for hips, waist, spine and shoulders.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/low_lunge_side_reach.mp4',
    thumbnailAssetPath: 'assets/images/low_lunge_side_reach.jpg',
    duration: Duration(seconds: 14),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.hips,
      BodyRegion.waist,
      BodyRegion.spine,
      BodyRegion.shoulders,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip wideSquatBreath = VideoClip(
    id: 'wide-squat-breath',
    title: 'Wide Squat Breath',
    description:
        'A grounded wide squat hold for hips, pelvic floor, thighs and knees.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/wide_squat_breath.mp4',
    thumbnailAssetPath: 'assets/images/wide_squat_breath.jpg',
    duration: Duration(seconds: 10),
    bodyRegions: [
      BodyRegion.hips,
      BodyRegion.pelvicFloor,
      BodyRegion.upperThighs,
      BodyRegion.knees,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip warriorChestOpener = VideoClip(
    id: 'warrior-chest-opener',
    title: 'Warrior Chest Opener',
    description:
        'A strong standing stretch for chest, shoulders, hips and thighs.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/warrior_chest_opener.mp4',
    thumbnailAssetPath: 'assets/images/warrior_chest_opener.jpg',
    duration: Duration(seconds: 8),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.chest,
      BodyRegion.shoulders,
      BodyRegion.hips,
      BodyRegion.upperThighs,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip standingSideLegSwing = VideoClip(
    id: 'standing-side-leg-swing',
    title: 'Standing Side Leg Swing',
    description:
        'A light dynamic leg movement for hips, lower thighs and ankles.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/standing_side_leg_swing.mp4',
    thumbnailAssetPath: 'assets/images/standing_side_leg_swing.jpg',
    duration: Duration(seconds: 8),
    bodyRegions: [
      BodyRegion.hips,
      BodyRegion.lowerThighs,
      BodyRegion.ankles,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip standingSplitHold = VideoClip(
    id: 'standing-split-hold',
    title: 'Standing Split Hold',
    description:
        'A standing split stretch for hips, thighs, knees and ankles.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/standing_split_hold.mp4',
    thumbnailAssetPath: 'assets/images/standing_split_hold.jpg',
    duration: Duration(seconds: 8),
    bodyRegions: [
      BodyRegion.hips,
      BodyRegion.upperThighs,
      BodyRegion.lowerThighs,
      BodyRegion.ankles,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip lizardTwist = VideoClip(
    id: 'lizard-twist',
    title: 'Lizard Twist',
    description:
        'A deep lunge twist for hips, spine, chest and shoulders.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/lizard_twist.mp4',
    thumbnailAssetPath: 'assets/images/lizard_twist.jpg',
    duration: Duration(seconds: 8),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.hips,
      BodyRegion.spine,
      BodyRegion.chest,
      BodyRegion.shoulders,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip standingArmReach = VideoClip(
    id: 'standing-arm-reach',
    title: 'Standing Arm Reach',
    description:
        'A simple standing upper-body reach for shoulders, arms and spine.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/standing_arm_reach.mp4',
    thumbnailAssetPath: 'assets/images/standing_arm_reach.jpg',
    duration: Duration(seconds: 10),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.shoulders,
      BodyRegion.arms,
      BodyRegion.spine,
      BodyRegion.chest,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip warriorTwoHold = VideoClip(
    id: 'warrior-two-hold',
    title: 'Warrior Two Hold',
    description:
        'A steady warrior hold for shoulders, arms, hips, thighs and knees.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/warrior_two_hold.mp4',
    thumbnailAssetPath: 'assets/images/warrior_two_hold.jpg',
    duration: Duration(seconds: 10),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.shoulders,
      BodyRegion.arms,
      BodyRegion.hips,
      BodyRegion.upperThighs,
      BodyRegion.knees,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip dancerBalance = VideoClip(
    id: 'dancer-balance',
    title: 'Dancer Balance',
    description:
        'A standing balance stretch for hips, thighs, shoulders, spine and ankles.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/dancer_balance.mp4',
    thumbnailAssetPath: 'assets/images/dancer_balance.jpg',
    duration: Duration(seconds: 8),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.hips,
      BodyRegion.upperThighs,
      BodyRegion.shoulders,
      BodyRegion.spine,
      BodyRegion.ankles,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip goddessLungeFlow = VideoClip(
    id: 'goddess-lunge-flow',
    title: 'Goddess Lunge Flow',
    description:
        'A lower-body flow for hips, pelvic floor, thighs and knees.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/goddess_lunge_flow.mp4',
    thumbnailAssetPath: 'assets/images/goddess_lunge_flow.jpg',
    duration: Duration(seconds: 11),
    bodyRegions: [
      BodyRegion.hips,
      BodyRegion.pelvicFloor,
      BodyRegion.upperThighs,
      BodyRegion.knees,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip treeBalance = VideoClip(
    id: 'tree-balance',
    title: 'Tree Balance',
    description:
        'A quiet standing balance for hips, knees, ankles and whole-body focus.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/tree_balance.mp4',
    thumbnailAssetPath: 'assets/images/tree_balance.jpg',
    duration: Duration(seconds: 9),
    bodyRegions: [
      BodyRegion.hips,
      BodyRegion.knees,
      BodyRegion.ankles,
      BodyRegion.wholeBody,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip seatedSpinalTwist = VideoClip(
    id: 'seated-spinal-twist',
    title: 'Seated Spinal Twist',
    description:
        'A seated twist for spine, waist, hips and lower back mobility.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/seated_spinal_twist.mp4',
    thumbnailAssetPath: 'assets/images/seated_spinal_twist.jpg',
    duration: Duration(seconds: 9),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.spine,
      BodyRegion.waist,
      BodyRegion.hips,
      BodyRegion.lowerBack,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip easySeatBreath = VideoClip(
    id: 'easy-seat-breath',
    title: 'Easy Seat Breath',
    description:
        'A calm seated breathing clip for hips, spine, pelvic floor and whole body.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/easy_seat_breath.mp4',
    thumbnailAssetPath: 'assets/images/easy_seat_breath.jpg',
    duration: Duration(seconds: 11),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.hips,
      BodyRegion.spine,
      BodyRegion.pelvicFloor,
      BodyRegion.wholeBody,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip outdoorWheelPrep = VideoClip(
    id: 'outdoor-wheel-prep',
    title: 'Outdoor Wheel Prep',
    description:
        'A deep back-body opening movement for spine, chest, shoulders and hips.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/outdoor_wheel_prep.mp4',
    thumbnailAssetPath: 'assets/images/outdoor_wheel_prep.jpg',
    duration: Duration(seconds: 27),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.spine,
      BodyRegion.chest,
      BodyRegion.shoulders,
      BodyRegion.hips,
      BodyRegion.upperThighs,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip cobraHeartLift = VideoClip(
    id: 'cobra-heart-lift',
    title: 'Cobra Heart Lift',
    description:
        'A prone heart-opening lift for chest, spine, shoulders, neck and upper back.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/cobra_heart_lift.mp4',
    thumbnailAssetPath: 'assets/images/cobra_heart_lift.jpg',
    duration: Duration(seconds: 38),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.chest,
      BodyRegion.spine,
      BodyRegion.shoulders,
      BodyRegion.upperBack,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip kneelingCamelOpening = VideoClip(
    id: 'kneeling-camel-opening',
    title: 'Kneeling Camel Opening',
    description:
        'A kneeling camel-inspired stretch for chest, spine, neck, hips and thighs.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/kneeling_camel_opening.mp4',
    thumbnailAssetPath: 'assets/images/kneeling_camel_opening.jpg',
    duration: Duration(seconds: 47),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.chest,
      BodyRegion.spine,
      BodyRegion.hips,
      BodyRegion.upperThighs,
      BodyRegion.knees,
    ],
    rythm: Rythm.holding,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip standingChestExpansion = VideoClip(
    id: 'standing-chest-expansion',
    title: 'Standing Chest Expansion',
    description:
        'A standing upper-body opener for chest, shoulders, arms, neck and upper back.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/standing_chest_expansion.mp4',
    thumbnailAssetPath: 'assets/images/standing_chest_expansion.jpg',
    duration: Duration(seconds: 38),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.chest,
      BodyRegion.shoulders,
      BodyRegion.arms,
      BodyRegion.upperBack,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const VideoClip standingSunReach = VideoClip(
    id: 'standing-sun-reach',
    title: 'Standing Sun Reach',
    description:
        'A simple standing reach for shoulders, arms, chest, neck, spine and whole body.',
    creatorId: 'seed-library',
    creatorName: 'FeelGood Library',
    videoAssetPath: 'assets/videos/standing_sun_reach.mp4',
    thumbnailAssetPath: 'assets/images/standing_sun_reach.jpg',
    duration: Duration(seconds: 29),
    bodyRegions: [
      BodyRegion.neck,
      BodyRegion.shoulders,
      BodyRegion.arms,
      BodyRegion.chest,
      BodyRegion.spine,
      BodyRegion.wholeBody,
    ],
    rythm: Rythm.shifting,
    videoType: VideoType.followAlong,
    environment: VideoEnvironment.nature,
    visibility: VisibilityStatus.public,
  );

  static const List<VideoClip> videos = [
    outdoorBridgeFlow,
    supineCoreKneeFold,
    supineLegHug,
    supineArmChestOpener,
    seatedKneeHug,
    beachChildsPose,
    standingQuadBalance,
    lowLungeSideReach,
    wideSquatBreath,
    warriorChestOpener,
    standingSideLegSwing,
    standingSplitHold,
    lizardTwist,
    standingArmReach,
    warriorTwoHold,
    dancerBalance,
    goddessLungeFlow,
    treeBalance,
    seatedSpinalTwist,
    easySeatBreath,
    outdoorWheelPrep,
    cobraHeartLift,
    kneelingCamelOpening,
    standingChestExpansion,
    standingSunReach,
  ];

  static List<PracticePlaylist> practices = [
    PracticePlaylist(
      id: 'morning-mobility',
      title: 'Morning Mobility',
      description:
          'A gentle morning sequence for hips, spine and whole-body wake-up.',
      clips: [
        easySeatBreath,
        seatedSpinalTwist,
        outdoorBridgeFlow,
        lowLungeSideReach,
      ],
      createdAt: DateTime(2026, 5, 15),
      isDownloaded: true,
    ),
    PracticePlaylist(
      id: 'hip-opening-flow',
      title: 'Hip Opening Flow',
      description:
          'A lower-body focused practice for hips, thighs and pelvic floor.',
      clips: [
        wideSquatBreath,
        goddessLungeFlow,
        lizardTwist,
        standingQuadBalance,
      ],
      createdAt: DateTime(2026, 5, 17),
      isDownloaded: false,
    ),
  ];
}