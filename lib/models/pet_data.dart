class PetData {
  final String id;
  final String name;
  final String description;
  final String imagePath;
  final int unlockLevel;
  final String rarity;
  final String ability;

  const PetData({
    required this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.unlockLevel,
    required this.rarity,
    required this.ability,
  });
}

final List<PetData> allPets = [
  // Starter pets
  PetData(
    id: 'pig',
    name: 'STUDIOSO',
    description: 'Il tuo fedele maialino compagno di studio',
    imagePath: 'assets/images/pet_baby.png',
    unlockLevel: 1,
    rarity: 'COMUNE',
    ability: 'Focus +10%',
  ),
  
  // Livello 2-5
  PetData(
    id: 'bear',
    name: 'ORSO SAGGIO',
    description: 'Un orso che ama leggere libri antichi',
    imagePath: 'assets/images/pet_bear.png',
    unlockLevel: 3,
    rarity: 'COMUNE',
    ability: 'Memoria +15%',
  ),
  
  PetData(
    id: 'cat',
    name: 'GATTO CURIOSO',
    description: 'Sempre pronto ad esplorare nuove materie',
    imagePath: 'assets/images/pet_cat.png',
    unlockLevel: 4,
    rarity: 'COMUNE',
    ability: 'Velocità +12%',
  ),
  
  PetData(
    id: 'dog',
    name: 'CANE FEDELE',
    description: 'Non ti abbandona mai durante le sessioni',
    imagePath: 'assets/images/pet_dog.png',
    unlockLevel: 5,
    rarity: 'RARO',
    ability: 'Motivazione +20%',
  ),
  
  // Livello 6-10
  PetData(
    id: 'owl',
    name: 'GUFO NOTTURNO',
    description: 'Perfetto per le sessioni di studio serali',
    imagePath: 'assets/images/pet_owl.png',
    unlockLevel: 6,
    rarity: 'RARO',
    ability: 'Studio notturno +25%',
  ),
  
  PetData(
    id: 'fox',
    name: 'VOLPE ASTUTA',
    description: 'Ti aiuta a risolvere problemi complessi',
    imagePath: 'assets/images/pet_fox.png',
    unlockLevel: 7,
    rarity: 'RARO',
    ability: 'Problem solving +18%',
  ),
  
  PetData(
    id: 'rabbit',
    name: 'CONIGLIO VELOCE',
    description: 'Accelera il tuo apprendimento',
    imagePath: 'assets/images/pet_rabbit.png',
    unlockLevel: 8,
    rarity: 'RARO',
    ability: 'Apprendimento +22%',
  ),
  
  PetData(
    id: 'turtle',
    name: 'TARTARUGA PAZIENTE',
    description: 'Ti insegna la perseveranza nello studio',
    imagePath: 'assets/images/pet_turtle.png',
    unlockLevel: 9,
    rarity: 'RARO',
    ability: 'Concentrazione +30%',
  ),
  
  PetData(
    id: 'elephant',
    name: 'ELEFANTE MNEMONICO',
    description: 'Non dimentica mai quello che studia',
    imagePath: 'assets/images/pet_elephant.png',
    unlockLevel: 10,
    rarity: 'EPICO',
    ability: 'Memoria perfetta +35%',
  ),
  
  // Livello 11-15
  PetData(
    id: 'panda',
    name: 'PANDA ZEN',
    description: 'Mantiene la calma durante gli esami',
    imagePath: 'assets/images/pet_panda.png',
    unlockLevel: 11,
    rarity: 'EPICO',
    ability: 'Anti-stress +40%',
  ),
  
  PetData(
    id: 'wolf',
    name: 'LUPO LEADER',
    description: 'Ti guida verso il successo accademico',
    imagePath: 'assets/images/pet_wolf.png',
    unlockLevel: 12,
    rarity: 'EPICO',
    ability: 'Leadership +28%',
  ),
  
  PetData(
    id: 'monkey',
    name: 'SCIMMIA GENIALE',
    description: 'Risolve equazioni in un batter d\'occhio',
    imagePath: 'assets/images/pet_monkey.png',
    unlockLevel: 13,
    rarity: 'EPICO',
    ability: 'Matematica +45%',
  ),
  
  PetData(
    id: 'penguin',
    name: 'PINGUINO COOL',
    description: 'Mantiene la freddezza sotto pressione',
    imagePath: 'assets/images/pet_penguin.png',
    unlockLevel: 14,
    rarity: 'EPICO',
    ability: 'Sangue freddo +32%',
  ),
  
  PetData(
    id: 'lion',
    name: 'LEONE CORAGGIOSO',
    description: 'Ti dà il coraggio di affrontare ogni sfida',
    imagePath: 'assets/images/pet_lion.png',
    unlockLevel: 15,
    rarity: 'LEGGENDARIO',
    ability: 'Coraggio +50%',
  ),
  
  // Livello 16-20
  PetData(
    id: 'dragon',
    name: 'DRAGO SAPIENTE',
    description: 'Custode di antiche conoscenze',
    imagePath: 'assets/images/pet_dragon.png',
    unlockLevel: 16,
    rarity: 'LEGGENDARIO',
    ability: 'Saggezza +55%',
  ),
  
  PetData(
    id: 'phoenix',
    name: 'FENICE RINASCENTE',
    description: 'Risorge dalle sconfitte più forte di prima',
    imagePath: 'assets/images/pet_phoenix.png',
    unlockLevel: 18,
    rarity: 'LEGGENDARIO',
    ability: 'Resilienza +60%',
  ),
  
  PetData(
    id: 'unicorn',
    name: 'UNICORNO MAGICO',
    description: 'Porta magia nel tuo apprendimento',
    imagePath: 'assets/images/pet_unicorn.png',
    unlockLevel: 20,
    rarity: 'MITICO',
    ability: 'Ispirazione +65%',
  ),
  
  // Pets speciali
  PetData(
    id: 'robot',
    name: 'ROBOT QUANTICO',
    description: 'Calcola a velocità della luce',
    imagePath: 'assets/images/pet_robot.png',
    unlockLevel: 22,
    rarity: 'MITICO',
    ability: 'Calcolo +70%',
  ),
  
  PetData(
    id: 'alien',
    name: 'ALIENO COSMICO',
    description: 'Conosce i segreti dell\'universo',
    imagePath: 'assets/images/pet_alien.png',
    unlockLevel: 25,
    rarity: 'MITICO',
    ability: 'Conoscenza universale +80%',
  ),
  
  PetData(
    id: 'crystal',
    name: 'CRISTALLO ETERNO',
    description: 'Amplifica ogni tua capacità mentale',
    imagePath: 'assets/images/pet_crystal.png',
    unlockLevel: 30,
    rarity: 'DIVINO',
    ability: 'Amplificazione totale +100%',
  ),
];
