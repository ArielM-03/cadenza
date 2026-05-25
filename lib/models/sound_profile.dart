class SoundProfile {
  final String name;
  final String description;
  final List<String> genres;
  final List<Map<String, dynamic>> artists;

  const SoundProfile({
    required this.name,
    required this.description,
    required this.genres,
    required this.artists,
  });
}

const Map<String, SoundProfile> soundProfiles = {
  'Wanderer': SoundProfile(
    name: 'The Wanderer',
    description: 'You gravitate toward music that feels like a memory. Hazy, emotional, and deeply personal.',
    genres: ['Indie', 'Dream Pop', 'Shoegaze'],
    artists: [
      {
        'name': 'Cigarettes After Sex',
        'songs': ['Apocalypse', 'K', "You're All I Want"],
      },
      {
        'name': 'The Marias',
        'songs': ['Paranoia', 'Nobody New', 'No One Noticed'],
      },
      {
        'name': 'Tame Impala',
        'songs': ['Dracula', 'The Less I Know The Better', 'One More Hour'],
      },
    ],
  ),
  'Bard': SoundProfile(
    name: 'The Bard',
    description: 'You live for music that fills a room. Bright, anthemic, and impossible to ignore.',
    genres: ['Pop', 'K-Pop', 'Dance'],
    artists: [
      {
        'name': 'Sabrina Carpenter',
        'songs': ['Juno', 'Espresso', 'Please Please Please'],
      },
      {
        'name': 'BTS',
        'songs': ['Dynamite', 'SWIM', 'DNA'],
      },
      {
        'name': 'The Weeknd',
        'songs': ['Blinding Lights', 'Starboy', 'In The Night'],
      },
    ],
  ),
  'Arcanist': SoundProfile(
    name: 'The Arcanist',
    description: 'You are drawn to sound as texture. Hypnotic, layered, and otherworldly.',
    genres: ['Electronic', 'Dance', 'Synth'],
    artists: [
      {
        'name': 'Daft Punk',
        'songs': ['Instant Crush', 'Something About Us', 'Aerodynamic'],
      },
      {
        'name': 'Deadmau5',
        'songs': ['Escape', 'The Veldt', 'Ghosts N Stuff'],
      },
      {
        'name': 'Aphex Twin',
        'songs': ['Xtal', 'Pulsewidth', '#3'],
      },
    ],
  ),
  'Berserker': SoundProfile(
    name: 'The Berserker',
    description: 'You need music that matches your intensity. Raw, powerful, and unrelenting.',
    genres: ['Metal', 'Alt-Metal', 'Nu-Metal'],
    artists: [
      {
        'name': 'Sleep Token',
        'songs': ['The Summoning', 'Vore', 'Dangerous'],
      },
      {
        'name': 'Metallica',
        'songs': ['Master of Puppets', 'Enter Sandman', 'One'],
      },
      {
        'name': 'Korn',
        'songs': ['Freak on a Leash', 'Blind', 'Coming Undone'],
      },
    ],
  ),
  'Sage': SoundProfile(
    name: 'The Sage',
    description: 'You listen with intention. You want lyrics that cut deep and words that linger.',
    genres: ['Hip-Hop', 'Rap'],
    artists: [
      {
        'name': 'Drake',
        'songs': ["God's Plan", 'Hotline Bling', 'HYFR'],
      },
      {
        'name': 'Eminem',
        'songs': ['Lose Yourself', 'Stan', 'Rap God'],
      },
      {
        'name': 'Kendrick Lamar',
        'songs': ['HUMBLE.', 'DNA.', 'Alright'],
      },
    ],
  ),
};