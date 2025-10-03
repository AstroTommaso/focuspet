import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';
import '../models/pet_collection.dart';

class PetsScreen extends StatefulWidget {
  const PetsScreen({super.key});

  @override
  State<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends State<PetsScreen> {

  @override
  Widget build(BuildContext context) {
    return Consumer<GameState>(
      builder: (context, gameState, child) {
        return Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFF9BD8F3),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Titolo "SCEGLI PET"
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE77AB5),
                  border: Border.all(color: const Color(0xFF2D1836), width: 4),
                  boxShadow: const [
                    BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                  ],
                ),
                child: const Text(
                  "COLLEZIONE PETS",
                  style: TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: 16,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              // Sottotitolo con statistiche
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  border: Border.all(color: const Color(0xFF2D1836), width: 2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "SBLOCCATI: ${_getUnlockedCount(gameState.level)}/${allPets.length}",
                      style: const TextStyle(
                        fontFamily: "PressStart2P",
                        fontSize: 8,
                        color: Color(0xFF2D1836),
                      ),
                    ),
                    Text(
                      "LIVELLO: ${gameState.level}",
                      style: const TextStyle(
                        fontFamily: "PressStart2P",
                        fontSize: 8,
                        color: Color(0xFF2D1836),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              
              // Lista pets con scroll ottimizzato
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: allPets.length,
                  itemBuilder: (context, index) {
                    final pet = allPets[index];
                    final isUnlocked = gameState.isPetUnlocked(pet.id);
                    final isActive = gameState.activePetId == pet.id;
                    
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: _buildCompactPetCard(pet, isUnlocked, isActive, gameState),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  int _getUnlockedCount(int level) {
    return allPets.where((pet) => level >= pet.unlockLevel).length;
  }

  Color _getRarityColor(String rarity) {
    switch (rarity) {
      case 'COMUNE': return const Color(0xFF7EDB8A);
      case 'RARO': return const Color(0xFF6AD1F3);
      case 'EPICO': return const Color(0xFFE77AB5);
      case 'LEGGENDARIO': return const Color(0xFFB2A3C2);
      case 'MITICO': return const Color(0xFFFFD700);
      default: return const Color(0xFF7EDB8A);
    }
  }

  Widget _buildCompactPetCard(Pet pet, bool isUnlocked, bool isActive, GameState gameState) {
    final color = Color(pet.color);
    final rarityColor = _getRarityColor(pet.rarity);
    
    return GestureDetector(
      onTap: isUnlocked ? () {
        gameState.setActivePet(pet.id);
      } : null,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUnlocked ? Colors.white : Colors.grey.withOpacity(0.3),
          border: Border.all(
            color: isActive ? color : const Color(0xFF2D1836),
            width: isActive ? 4 : 2,
          ),
          boxShadow: isActive ? const [
            BoxShadow(color: Colors.black38, offset: Offset(2, 2))
          ] : null,
        ),
        child: Row(
          children: [
            // Immagine pet (placeholder per ora, poi sarà GIF)
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                border: Border.all(color: const Color(0xFF2D1836), width: 2),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Text(
                      pet.name.substring(0, 2),
                      style: TextStyle(
                        fontFamily: "PressStart2P",
                        fontSize: 14,
                        color: isUnlocked ? color : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (!isUnlocked)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: const Center(
                        child: Icon(Icons.lock, color: Colors.white, size: 20),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            
            // Info pet
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nome e livello richiesto
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          pet.name,
                          style: TextStyle(
                            fontFamily: "PressStart2P",
                            fontSize: 10,
                            color: isUnlocked ? const Color(0xFF2D1836) : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: rarityColor,
                          border: Border.all(color: const Color(0xFF2D1836), width: 1),
                        ),
                        child: Text(
                          "Lv${pet.unlockLevel}",
                          style: const TextStyle(
                            fontFamily: "PressStart2P",
                            fontSize: 7,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  
                  // Rarità e abilità
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                        decoration: BoxDecoration(
                          color: rarityColor.withOpacity(0.3),
                          border: Border.all(color: const Color(0xFF2D1836), width: 1),
                        ),
                        child: Text(
                          pet.rarity,
                          style: TextStyle(
                            fontFamily: "PressStart2P",
                            fontSize: 6,
                            color: isUnlocked ? const Color(0xFF2D1836) : Colors.grey,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          pet.ability,
                          style: TextStyle(
                            fontFamily: "PressStart2P",
                            fontSize: 6,
                            color: isUnlocked ? color : Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  
                  // Condizione di sblocco o status
                  Text(
                    isUnlocked 
                      ? (isActive ? "✓ ATTIVO" : "DISPONIBILE")
                      : pet.unlockCondition,
                    style: TextStyle(
                      fontFamily: "PressStart2P",
                      fontSize: 6,
                      color: isUnlocked 
                        ? (isActive ? Colors.green : const Color(0xFF2D1836))
                        : Colors.grey,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            
            // Indicatore attivo
            if (isActive && isUnlocked)
              Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: Color(0xFF7EDB8A),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.check, color: Colors.white, size: 8),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
