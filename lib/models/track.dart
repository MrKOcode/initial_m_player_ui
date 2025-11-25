class Track {
  final String title;
  final String artist;
  final Duration duration;

  const Track({
    required this.title,
    required this.artist,
    required this.duration,
  });
}

const mockTracks = <Track>[
  Track(
    title: 'Rocknroll',
    artist: 'Unknown Artist',
    duration: Duration(minutes: 3, seconds: 45),
  ),
  Track(
    title: 'The Scientist',
    artist: 'Coldplay (Local MP3)',
    duration: Duration(minutes: 4, seconds: 30),
  ),
  Track(
    title: 'Blue Dragon Charizard', 
    artist: 'Initial M',
    duration: Duration(minutes: 2, seconds: 58),
  ),
];
