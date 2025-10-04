import 'package:flutter/material.dart';
import 'package:travelapp/models/category.dart';
import 'package:travelapp/models/trips.dart';


const Categories_data = const [
  Category(
    id: 'c1',
    title: 'mountains',
    imageUrl:
        'https://images.unsplash.com/photo-1575728252059-db43d03fc2de?ixid=MXwxMjA3fDB8MHxzZWFyY2h8NTh8fG1vdW5hdGluc3xlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=400&q=',
  ),
  Category(
    id: 'c2',
    title: 'lakes',
    imageUrl:
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?ixid=MXwxMjA3fDB8MHxzZWFyY2h8NHx8bGFrZXxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=400&q=60',
  ),
  Category(
    id: 'c3',
    title: 'beaches',
    imageUrl:
        'https://images.unsplash.com/photo-1493558103817-58b2924bce98?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MTAxfHxiZWFjaHxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=400&q=60',
  ),
  Category(
    id: 'c4',
    title: 'deserts',
    imageUrl:
        'https://images.unsplash.com/photo-1473580044384-7ba9967e16a0?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MXx8ZGVzZXJ0fGVufDB8fDB8&ixlib=rb-1.2.1&auto=format&fit=crop&w=400&q=60',
  ),
  Category(
    id: 'c5',
    title: 'cities',
    imageUrl:
        'https://images.unsplash.com/photo-1467269204594-9661b134dd2b?ixid=MXwxMjA3fDB8MHxzZWFyY2h8NjR8fHRyYXZlbHxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=400&q=60',
  ),
  Category(
    id: 'c6',
    title: 'skiing',
    imageUrl:
        'https://images.unsplash.com/photo-1605540436563-5bca919ae766?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MXx8c2tpaW5nfGVufDB8fDB8&ixlib=rb-1.2.1&auto=format&fit=crop&w=400&q=60',
  ),
];






const Trips_data = const [
 Trip(
  id: 'm1',
  categories: [
    'c1',
  ],
  title: 'Alps Mountain',
  tripType: TripType.Exploration,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1611523658822-385aa008324c?ixid=MXwxMjA3fDB8MHxzZWFyY2h8N3x8bW91bmF0aW5zfGVufDB8fDB8&ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
  duration: 20,
  activities: [
    'Exploring snowy mountain trails',
    'Guided hiking adventure',
    'Visiting traditional alpine villages',
    'Tasting local mountain food',
    'Relaxing with panoramic views',
    'Skiing and snowboarding',
    'Cable car ride over the mountains',
    'Photography sessions at scenic spots'
  ],
  program: [
    'Day 1: Arrival and check-in at the mountain lodge.',
    'Day 2: Guided hiking through scenic trails.',
    'Day 3: Visit alpine villages and cultural sites.',
    'Day 4: Skiing and snowboarding activities.',
    'Day 5: Cable car ride with panoramic views.',
    'Day 6: Enjoy local food and relax in nature.',
    'Day 7: Free day for personal exploration.',
    'Day 8: Photography and nature walks.',
    'Day 9: Visit historical landmarks in the region.',
    'Day 10: Departure and farewell from the Alps.'
  ],
  isInSummer: false,
  isForFamilies: true,
  isInWinter: true,
),
Trip(
  id: 'm2',
  categories: [
    'c1',
  ],
  title: 'Southern Mountains',
  tripType: TripType.Exploration,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1612456225451-bb8d10d0131d?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MjZ8fG1vdW5hdGluc3xlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
  duration: 10,
  activities: [
    'Visiting historical sites',
    'Guided walking tours',
    'Exploring local markets and shopping',
    'Enjoying traditional lunch meals',
    'Admiring natural mountain views',
    'Photography sessions in scenic areas',
    'Camping in the wilderness',
    'Learning about local traditions and culture'
  ],
  program: [
    'Day 1: Arrival and welcome at the mountain camp.',
    'Day 2: Visit historical sites and discover the region’s history.',
    'Day 3: Guided walking tour through mountain trails.',
    'Day 4: Explore local markets and enjoy shopping.',
    'Day 5: Traditional lunch at a local restaurant.',
    'Day 6: Photography and enjoying panoramic nature views.',
    'Day 7: Overnight camping experience in the mountains.',
    'Day 8: Visit mountain villages and learn about traditions.',
    'Day 9: Free day for personal exploration.',
    'Day 10: Farewell and departure from the Southern Mountains.'
  ],
  isInSummer: false,
  isForFamilies: false,
  isInWinter: true,
),

  Trip(
  id: 'm3',
  categories: [
    'c1',
  ],
  title: 'High Mountains',
  tripType: TripType.Recovery,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1592221912790-2b4df8882ea9?ixid=MXwxMjA3fDB8MHxzZWFyY2h8Mzd8fG1vdW5hdGluc3xlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
  duration: 10,
  activities: [
    'Visiting archaeological sites',
    'Guided walking tours',
    'Exploring local markets',
    'Enjoying traditional lunch meals',
    'Relaxing with breathtaking mountain views',
    'Yoga and meditation sessions',
    'Spa and wellness treatments',
    'Camping under the stars',
    'Cultural exchange with local villagers',
    'Nature photography'
  ],
  program: [
    'Day 1: Arrival and check-in at the mountain retreat.',
    'Day 2: Guided walking tour and light hiking.',
    'Day 3: Visit archaeological and historical sites.',
    'Day 4: Relaxation with yoga and meditation sessions.',
    'Day 5: Explore local markets and enjoy traditional food.',
    'Day 6: Spa and wellness treatments for recovery.',
    'Day 7: Photography and nature exploration.',
    'Day 8: Visit nearby villages and cultural exchange.',
    'Day 9: Free day for personal relaxation.',
    'Day 10: Farewell and departure from the High Mountains.'
  ],
  isInSummer: false,
  isForFamilies: false,
  isInWinter: true,
),

Trip(
  id: 'm4',
  categories: [
    'c2',
    //'c1',
  ],
  title: 'Great Lake',
  tripType: TripType.Activities,
  season: Season.Spring,
  imageUrl:
      'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?ixid=MXwxMjA3fDB8MHxzZWFyY2h8OXx8bGFrZXxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
  duration: 10,
  activities: [
    'Boating on the lake',
    'Swimming and water sports',
    'Fishing experience',
    'Exploring nearby archaeological sites',
    'Picnic by the lakeside',
    'Hiking around the lake',
    'Cycling through scenic trails',
    'Local market shopping',
    'Tasting traditional food',
    'Photography sessions at sunset'
  ],
  program: [
    'Day 1: Arrival and check-in near the lake.',
    'Day 2: Boating tour and relaxation by the water.',
    'Day 3: Swimming and water sports activities.',
    'Day 4: Fishing and lakeside picnic.',
    'Day 5: Hiking around the surrounding nature.',
    'Day 6: Cycling and exploring scenic trails.',
    'Day 7: Visit nearby archaeological sites.',
    'Day 8: Shopping at local markets and food tasting.',
    'Day 9: Photography and enjoying the sunset view.',
    'Day 10: Farewell and departure from the Great Lake.'
  ],
  isInSummer: false,
  isForFamilies: true,
  isInWinter: false,
),

Trip(
  id: 'm5',
  categories: [
    'c2',
    //'c1',
  ],
  title: 'Small Lakes',
  tripType: TripType.Activities,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1580100586938-02822d99c4a8?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MjF8fGxha2V8ZW58MHx8MHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
  duration: 15,
  activities: [
    'Walking tours around the lakes',
    'Visiting nearby archaeological sites',
    'Boating and kayaking',
    'Fishing and relaxing by the water',
    'Local market shopping',
    'Traditional food tasting',
    'Cycling in scenic areas',
    'Picnic by the lakeside',
    'Photography at sunrise and sunset',
    'Cultural exchange with local villagers'
  ],
  program: [
    'Day 1: Arrival and check-in near the lakes.',
    'Day 2: Walking tour around the small lakes.',
    'Day 3: Boating and kayaking activities.',
    'Day 4: Fishing and lakeside relaxation.',
    'Day 5: Visit nearby archaeological sites.',
    'Day 6: Local market shopping and traditional food tasting.',
    'Day 7: Cycling and nature exploration.',
    'Day 8: Picnic by the lakeside.',
    'Day 9: Photography and scenic tours.',
    'Day 10: Cultural exchange with local villagers.',
    'Day 11: Free day for personal exploration.',
    'Day 12: Hiking around hidden trails near the lakes.',
    'Day 13: Relaxation and meditation by the water.',
    'Day 14: Final tour of the lakes and group activities.',
    'Day 15: Farewell and departure from the Small Lakes.'
  ],
  isInSummer: false,
  isForFamilies: false,
  isInWinter: true,
),

Trip(
  id: 'm6',
  categories: [
    'c2',
  ],
  title: 'Emerald Lake',
  tripType: TripType.Exploration,
  season: Season.Summer,
  imageUrl:
      'https://images.unsplash.com/photo-1501785888041-af3ef285b470?ixid=MXwxMjA3fDB8MHxzZWFyY2h8NHx8bGFrZXxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
  duration: 10,
  activities: [
    'Visit historical sites',
    'Walking city tour',
    'Shopping at local markets',
    'Enjoy lunch by the lake',
    'Admire scenic landscapes'
  ],
  program: [
    'Day 1: Arrival and check-in at the lakeside lodge.',
    'Day 2: Guided tour of nearby historical landmarks.',
    'Day 3: Walking tour around the lake and surrounding trails.',
    'Day 4: Shopping at traditional markets and local shops.',
    'Day 5: Picnic lunch with a view of the lake.',
    'Day 6: Boat ride and exploration of hidden lake spots.',
    'Day 7: Relaxation and leisure by the lakeshore.',
    'Day 8: Visit to nearby cultural attractions.',
    'Day 9: Free day for personal exploration.',
    'Day 10: Departure.'
  ],
  isInSummer: true,
  isForFamilies: false,
  isInWinter: false,
),
Trip(
  id: 'm7',
  categories: [
    'c3',
  ],
  title: 'First Beach',
  tripType: TripType.Exploration,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1493558103817-58b2924bce98?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MTAxfHxiZWFjaHxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
  duration: 10,
  activities: [
    'Visit archaeological sites',
    'Walking beach tour',
    'Shopping at seaside markets',
    'Seafood lunch experience',
    'Enjoying beautiful coastal views'
  ],
  program: [
    'Day 1: Arrival and check-in at the beachfront hotel.',
    'Day 2: Guided walking tour along the beach.',
    'Day 3: Visit to nearby archaeological and historical sites.',
    'Day 4: Shopping at local seaside markets.',
    'Day 5: Fresh seafood lunch by the shore.',
    'Day 6: Boat trip and coastal exploration.',
    'Day 7: Relaxation and leisure on the beach.',
    'Day 8: Visit to local cultural attractions.',
    'Day 9: Free day for personal exploration and water activities.',
    'Day 10: Departure.'
  ],
  isInSummer: false,
  isForFamilies: false,
  isInWinter: true,
),

Trip(
  id: 'm8',
  categories: [
    'c3',
  ],
  title: 'Grand Beach',
  tripType: TripType.Recovery,
  season: Season.Spring,
  imageUrl:
      'https://images.unsplash.com/photo-1519046904884-53103b34b206?ixid=MXwxMjA3fDB8MHxzZWFyY2h8Mnx8YmVhY2h8ZW58MHx8MHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
  duration: 10,
  activities: [
    'Relaxation on the beach',
    'Walking seaside tour',
    'Shopping at coastal markets',
    'Enjoying a healthy lunch',
    'Watching sunset views'
  ],
  program: [
    'Day 1: Arrival and beach relaxation.',
    'Day 2: Guided walking tour by the sea.',
    'Day 3: Shopping at local seaside markets.',
    'Day 4: Wellness and recovery activities.',
    'Day 5: Healthy lunch and seaside relaxation.',
    'Day 6: Light exploration of nearby sites.',
    'Day 7: Free day for personal relaxation.',
    'Day 8: Leisure and optional spa treatments.',
    'Day 9: Sunset views and cultural evening.',
    'Day 10: Departure.'
  ],
  isInSummer: false,
  isForFamilies: false,
  isInWinter: false,
),

Trip(
  id: 'm9',
  categories: [
    'c3',
  ],
  title: 'Rocky Beach',
  tripType: TripType.Exploration,
  season: Season.Summer,
  imageUrl:
      'https://images.unsplash.com/photo-1519602035691-16ac091344ef?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MjE1fHxiZWFjaHxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
  duration: 10,
  activities: [
    'Visit archaeological sites',
    'Walking exploration on rocky paths',
    'Shopping at local seaside markets',
    'Seafood lunch by the rocks',
    'Enjoy panoramic sea views'
  ],
  program: [
    'Day 1: Arrival and check-in near the rocky beach.',
    'Day 2: Guided walking tour on rocky seaside paths.',
    'Day 3: Exploration of nearby archaeological sites.',
    'Day 4: Shopping at local markets.',
    'Day 5: Seafood lunch experience.',
    'Day 6: Boat trip around the rocky coastline.',
    'Day 7: Relaxation and photography on the beach.',
    'Day 8: Visit to cultural and historical attractions.',
    'Day 9: Free day for swimming and personal exploration.',
    'Day 10: Departure.'
  ],
  isInSummer: true,
  isForFamilies: false,
  isInWinter: false,
),

 Trip(
  id: 'm10',
  categories: [
    'c4',
  ],
  title: 'Great Desert',
  tripType: TripType.Activities,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1473580044384-7ba9967e16a0?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MXx8ZGVzZXJ0fGVufDB8fDB8&ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
  duration: 10,
  activities: [
    'Visit archaeological sites',
    'Walking desert tour',
    'Shopping at traditional markets',
    'Lunch in the desert camp',
    'Enjoy desert sunset views'
  ],
  program: [
    'Day 1: Arrival and camp setup in the desert.',
    'Day 2: Guided desert walking tour.',
    'Day 3: Visit to archaeological sites.',
    'Day 4: Shopping at traditional desert markets.',
    'Day 5: Camel riding and desert exploration.',
    'Day 6: Lunch in the desert with local cuisine.',
    'Day 7: Sandboarding and adventure activities.',
    'Day 8: Relaxation and stargazing at night.',
    'Day 9: Cultural evening with desert tribes.',
    'Day 10: Departure.'
  ],
  isInSummer: false,
  isForFamilies: true,
  isInWinter: true,
),

Trip(
  id: 'm11',
  categories: [
    'c4',
  //  'c1',
  ],
  title: 'Western Desert',
  tripType: TripType.Activities,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MTB8fHRyYXZlbHxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
  duration: 10,
  activities: [
    'Explore desert landscapes',
    'Walking tour across dunes',
    'Visit historical sites',
    'Lunch in desert oasis',
    'Enjoy panoramic desert views'
  ],
  program: [
    'Day 1: Arrival and welcome at the desert camp.',
    'Day 2: Walking exploration of the dunes.',
    'Day 3: Visit historical and cultural desert sites.',
    'Day 4: Shopping at local desert markets.',
    'Day 5: Lunch at an oasis.',
    'Day 6: Camel ride through the desert.',
    'Day 7: Relaxation and photography day.',
    'Day 8: Adventure activities in the desert.',
    'Day 9: Sunset views and cultural evening.',
    'Day 10: Departure.'
  ],
  isInSummer: false,
  isForFamilies: true,
  isInWinter: true,
),

Trip(
  id: 'm12',
  categories: [
    'c4',
  ],
  title: 'Sandy Desert',
  tripType: TripType.Activities,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1452022582947-b521d8779ab6?ixid=MXwxMjA3fDB8MHxzZWFyY2h8ODN8fGRlc2VydHxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
  duration: 10,
  activities: [
    'Visit archaeological sites',
    'Walking desert tour',
    'Shopping at desert markets',
    'Lunch at an oasis camp',
    'Enjoy beautiful desert landscapes'
  ],
  program: [
    'Day 1: Arrival and desert camp setup.',
    'Day 2: Guided desert walk.',
    'Day 3: Visit archaeological sites.',
    'Day 4: Shopping at desert markets.',
    'Day 5: Camel riding in sandy areas.',
    'Day 6: Oasis lunch and relaxation.',
    'Day 7: Desert adventure activities.',
    'Day 8: Stargazing in the desert.',
    'Day 9: Cultural evening with locals.',
    'Day 10: Departure.'
  ],
  isInSummer: false,
  isForFamilies: true,
  isInWinter: true,
),

Trip(
  id: 'm13',
  categories: [
    'c5',
  ],
  title: 'First City',
  tripType: TripType.Activities,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1498307833015-e7b400441eb8?ixid=MXwxMjA3fDB8MHxzZWFyY2h8NDJ8fHRyYXZlbHxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
  duration: 10,
  activities: [
    'Visit historical landmarks',
    'Walking city tour',
    'Shopping at city markets',
    'Lunch in a local restaurant',
    'Enjoy cityscape views'
  ],
  program: [
    'Day 1: Arrival and city tour.',
    'Day 2: Explore historical landmarks.',
    'Day 3: Walking tour of old city streets.',
    'Day 4: Shopping in local markets.',
    'Day 5: Visit museums and cultural centers.',
    'Day 6: Lunch at a traditional restaurant.',
    'Day 7: Free day for personal exploration.',
    'Day 8: Evening cultural event.',
    'Day 9: Photography and sightseeing.',
    'Day 10: Departure.'
  ],
  isInSummer: false,
  isForFamilies: true,
  isInWinter: true,
),

Trip(
  id: 'm14',
  categories: [
    'c5',
  ],
  title: 'Second City',
  tripType: TripType.Activities,
  season: Season.Winter,
  imageUrl:
      'https://images.unsplash.com/photo-1467269204594-9661b134dd2b?ixid=MXwxMjA3fDB8MHxzZWFyY2h8NjR8fHRyYXZlbHxlbnwwfHwwfA%3D%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
  duration: 10,
  activities: [
    'Explore historic buildings',
    'Walking city tour',
    'Shopping at traditional bazaars',
    'Lunch in a city café',
    'Enjoy cultural performances'
  ],
  program: [
    'Day 1: Arrival and orientation.',
    'Day 2: Walking tour of the city.',
    'Day 3: Visit to historical buildings.',
    'Day 4: Shopping at traditional bazaars.',
    'Day 5: Museum and cultural visits.',
    'Day 6: Lunch in a city café.',
    'Day 7: Attend a cultural performance.',
    'Day 8: Relaxation and personal activities.',
    'Day 9: Evening photography tour.',
    'Day 10: Departure.'
  ],
  isInSummer: false,
  isForFamilies: true,
  isInWinter: true,
),

    Trip(
    id: 'm15',
    categories: [
      'c5',
    ],
    title: 'Old City',
    tripType: TripType.Activities,
    season: Season.Winter,
    imageUrl:
        'https://images.unsplash.com/photo-1519923041107-e4dc8d9193da?ixid=MXwxMjA3fDB8MHxzZWFyY2h8Njd8fG9sZCUyMGNpdHl8ZW58MHx8MHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
    duration: 10,
    activities: [
      'Visiting historical sites',
      'Walking city tour',
      'Shopping at local markets',
      'Having lunch',
      'Enjoying scenic views'
    ],
    program: [
      'Arrival and orientation tour.',
      'Exploring the old streets and local shops.',
      'Visiting museums and landmarks.',
      'Evening relaxation and dinner.',
    ],
    isInSummer: true,
    isForFamilies: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm16',
    categories: [
      'c6',
    ],
    title: 'Skiing Adventure',
    tripType: TripType.Activities,
    season: Season.Winter,
    imageUrl:
        'https://images.unsplash.com/photo-1605540436563-5bca919ae766?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MXx8c2tpaW5nfGVufDB8fDB8&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
    duration: 10,
    activities: [
      'Skiing on snowy slopes',
      'Exploring mountain trails',
      'Shopping for winter gear',
      'Lunch at ski resort',
      'Enjoying snowy landscapes'
    ],
    program: [
      'Arrival at ski resort.',
      'Morning ski lessons.',
      'Afternoon free skiing.',
      'Evening gathering and dinner.',
    ],
    isInSummer: true,
    isForFamilies: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm17',
    categories: [
      'c6',
      'c2',
    ],
    title: 'Skydiving',
    tripType: TripType.Activities,
    season: Season.Winter,
    imageUrl:
        'https://images.unsplash.com/photo-1601024445121-e5b82f020549?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MTJ8fHBhcmFjaHV0ZSUyMGp1bXBpbmd8ZW58MHx8MHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=60',
    duration: 10,
    activities: [
      'Skydiving experience',
      'Safety training',
      'City exploration tour',
      'Lunch break',
      'Enjoying panoramic views'
    ],
    program: [
      'Arrival and registration.',
      'Safety briefing and training.',
      'Skydiving jump experience.',
      'Relaxation and sightseeing.',
    ],
    isInSummer: true,
    isForFamilies: true,
    isInWinter: true,
  ),




Trip(
  id: 'm18',
  categories: [
    'c3',
  ],
  title: 'Golden Beach',
  tripType: TripType.Activities,
  season: Season.Summer,
  imageUrl:
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=600&q=60',
  duration: 10,
  activities: [
    'Swimming in the sea',
    'Relaxing on the sand',
    'Playing beach sports',
    'Watching the sunset',
    'Eating seafood'
  ],
  program: [
    'Day 1: Arrival and welcome introduction.',
    'Day 2: Beach tour and swimming activities.',
    'Day 3: Short boat trip.',
    'Day 4: Sports and beach games.',
    'Day 5: Visit local markets.',
    'Day 6: Kayaking or diving.',
    'Day 7: Nearby exploration trip.',
    'Day 8: Full day of relaxation on the beach.',
    'Day 9: Evening party with music.',
    'Day 10: Farewell and return.'
  ],
  isInSummer: true,
  isForFamilies: true,
  isInWinter: false,
),


];