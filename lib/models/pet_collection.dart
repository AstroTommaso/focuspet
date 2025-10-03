class Pet {
  final String id;
  final String name;
  final String description;
  final String gifPath; // Per le future animazioni GIF
  final int unlockLevel;
  final String unlockCondition;
  final String rarity;
  final String ability;
  final int color; // Colore come int per facilità

  const Pet({
    required this.id,
    required this.name,
    required this.description,
    required this.gifPath,
    required this.unlockLevel,
    required this.unlockCondition,
    required this.rarity,
    required this.ability,
    required this.color,
  });
}

// Collezione completa di 20 pets
final List<Pet> allPets = [
  // STARTER (Livello 1)
  Pet(
    id: 'pig',
    name: 'MAIALINO',
    description: 'Il tuo primo compagno di studio',
    gifPath: 'assets/gifs/pig.gif',
    unlockLevel: 1,
    unlockCondition: 'Disponibile dall\'inizio',
    rarity: 'COMUNE',
    ability: 'Focus +10%',
    color: 0xFFE77AB5,
  ),

  // COMUNI (Livello 2-5)
  Pet(
    id: 'cat',
    name: 'GATTINO',
    description: 'Curioso e giocherellone',
    gifPath: 'assets/gifs/cat.gif',
    unlockLevel: 2,
    unlockCondition: 'Studia 30 minuti',
    rarity: 'COMUNE',
    ability: 'Concentrazione +12%',
    color: 0xFF7EDB8A,
  ),

  Pet(
    id: 'dog',
    name: 'CAGNOLINO',
    description: 'Fedele e motivante',
    gifPath: 'assets/gifs/dog.gif',
    unlockLevel: 3,
    unlockCondition: 'Completa 3 sessioni',
    rarity: 'COMUNE',
    ability: 'Motivazione +15%',
    color: 0xFF6AD1F3,
  ),

  Pet(
    id: 'rabbit',
    name: 'CONIGLIO',
    description: 'Veloce nell\'apprendimento',
    gifPath: 'assets/gifs/rabbit.gif',
    unlockLevel: 4,
    unlockCondition: 'Studia per 2 giorni consecutivi',
    rarity: 'COMUNE',
    ability: 'Velocità +18%',
    color: 0xFFB2A3C2,
  ),

  Pet(
    id: 'hamster',
    name: 'CRICETO',
    description: 'Piccolo ma determinato',
    gifPath: 'assets/gifs/hamster.gif',
    unlockLevel: 5,
    unlockCondition: 'Accumula 2 ore di studio',
    rarity: 'COMUNE',
    ability: 'Resistenza +20%',
    color: 0xFFFFB347,
  ),

  // RARI (Livello 6-10)
  Pet(
    id: 'owl',
    name: 'GUFO',
    description: 'Saggio e notturno',
    gifPath: 'assets/gifs/owl.gif',
    unlockLevel: 6,
    unlockCondition: 'Studia dopo le 22:00',
    rarity: 'RARO',
    ability: 'Saggezza +25%',
    color: 0xFF8A2BE2,
  ),

  Pet(
    id: 'fox',
    name: 'VOLPE',
    description: 'Astuta e intelligente',
    gifPath: 'assets/gifs/fox.gif',
    unlockLevel: 7,
    unlockCondition: 'Risolvi 10 problemi',
    rarity: 'RARO',
    ability: 'Astuzia +22%',
    color: 0xFFFF6347,
  ),

  Pet(
    id: 'bear',
    name: 'ORSETTO',
    description: 'Forte e protettivo',
    gifPath: 'assets/gifs/bear.gif',
    unlockLevel: 8,
    unlockCondition: 'Studia 5 ore totali',
    rarity: 'RARO',
    ability: 'Forza +28%',
    color: 0xFF8B4513,
  ),

  Pet(
    id: 'penguin',
    name: 'PINGUINO',
    description: 'Calmo sotto pressione',
    gifPath: 'assets/gifs/penguin.gif',
    unlockLevel: 9,
    unlockCondition: 'Mantieni streak di 5 giorni',
    rarity: 'RARO',
    ability: 'Calma +30%',
    color: 0xFF4682B4,
  ),

  Pet(
    id: 'turtle',
    name: 'TARTARUGA',
    description: 'Lenta ma costante',
    gifPath: 'assets/gifs/turtle.gif',
    unlockLevel: 10,
    unlockCondition: 'Studia per 10 giorni',
    rarity: 'RARO',
    ability: 'Perseveranza +32%',
    color: 0xFF228B22,
  ),

  // EPICI (Livello 11-15)
  Pet(
    id: 'wolf',
    name: 'LUPO',
    description: 'Leader del branco',
    gifPath: 'assets/gifs/wolf.gif',
    unlockLevel: 11,
    unlockCondition: 'Raggiungi livello 11',
    rarity: 'EPICO',
    ability: 'Leadership +35%',
    color: 0xFF696969,
  ),

  Pet(
    id: 'eagle',
    name: 'AQUILA',
    description: 'Vista acuta e precisa',
    gifPath: 'assets/gifs/eagle.gif',
    unlockLevel: 12,
    unlockCondition: 'Completa 20 sessioni',
    rarity: 'EPICO',
    ability: 'Precisione +38%',
    color: 0xFF8B4513,
  ),

  Pet(
    id: 'lion',
    name: 'LEONE',
    description: 'Re della giungla',
    gifPath: 'assets/gifs/lion.gif',
    unlockLevel: 13,
    unlockCondition: 'Studia 15 ore totali',
    rarity: 'EPICO',
    ability: 'Coraggio +40%',
    color: 0xFFDAA520,
  ),

  Pet(
    id: 'elephant',
    name: 'ELEFANTE',
    description: 'Memoria di ferro',
    gifPath: 'assets/gifs/elephant.gif',
    unlockLevel: 14,
    unlockCondition: 'Mantieni streak di 10 giorni',
    rarity: 'EPICO',
    ability: 'Memoria +45%',
    color: 0xFF708090,
  ),

  Pet(
    id: 'panda',
    name: 'PANDA',
    description: 'Zen e rilassato',
    gifPath: 'assets/gifs/panda.gif',
    unlockLevel: 15,
    unlockCondition: 'Medita 50 sessioni',
    rarity: 'EPICO',
    ability: 'Zen +42%',
    color: 0xFF2F4F4F,
  ),

  // LEGGENDARI (Livello 16-18)
  Pet(
    id: 'dragon',
    name: 'DRAGO',
    description: 'Guardiano della conoscenza',
    gifPath: 'assets/gifs/dragon.gif',
    unlockLevel: 16,
    unlockCondition: 'Raggiungi livello 16',
    rarity: 'LEGGENDARIO',
    ability: 'Potere +50%',
    color: 0xFF8B0000,
  ),

  Pet(
    id: 'phoenix',
    name: 'FENICE',
    description: 'Rinasce dalle ceneri',
    gifPath: 'assets/gifs/phoenix.gif',
    unlockLevel: 17,
    unlockCondition: 'Supera 3 fallimenti',
    rarity: 'LEGGENDARIO',
    ability: 'Rinascita +55%',
    color: 0xFFFF4500,
  ),

  Pet(
    id: 'unicorn',
    name: 'UNICORNO',
    description: 'Magico e raro',
    gifPath: 'assets/gifs/unicorn.gif',
    unlockLevel: 18,
    unlockCondition: 'Studia 30 ore totali',
    rarity: 'LEGGENDARIO',
    ability: 'Magia +60%',
    color: 0xFFFF69B4,
  ),

  // MITICI (Livello 19-20)
  Pet(
    id: 'crystal',
    name: 'CRISTALLO',
    description: 'Energia pura',
    gifPath: 'assets/gifs/crystal.gif',
    unlockLevel: 19,
    unlockCondition: 'Perfeziona 100 sessioni',
    rarity: 'MITICO',
    ability: 'Purezza +65%',
    color: 0xFF9370DB,
  ),

  Pet(
    id: 'cosmic',
    name: 'COSMICO',
    description: 'Essere dell\'universo',
    gifPath: 'assets/gifs/cosmic.gif',
    unlockLevel: 20,
    unlockCondition: 'Maestro supremo',
    rarity: 'MITICO',
    ability: 'Infinito +100%',
    color: 0xFF4B0082,
  ),
];
