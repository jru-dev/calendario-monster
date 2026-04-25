import 'package:flutter/material.dart';

class CalendarGrid extends StatelessWidget {
  final DateTime currentDate;

  const CalendarGrid({super.key, required this.currentDate});

  List<int> getDaysInMonth() {
    int daysInMonth = DateTime(currentDate.year, currentDate.month + 1, 0).day;
    return List.generate(daysInMonth, (index) => index + 1);
  }

  int getFirstWeekday() {
    DateTime firstDay = DateTime(currentDate.year, currentDate.month, 1);
    return firstDay.weekday - 1;
  }
  
  bool isToday(int day) {
    final now = DateTime.now();
    return currentDate.year == now.year && 
           currentDate.month == now.month && 
           day == now.day;
  }
  
  // Función para verificar si un día específico es domingo
  bool isSunday(int index, int dayNumber) {
    // Obtener la posición real en el calendario
    final firstWeekday = getFirstWeekday();
    final dayPosition = index - firstWeekday;
    if (dayPosition < 0 || dayPosition >= getDaysInMonth().length) return false;
    
    // Crear fecha y verificar si es domingo
    DateTime date = DateTime(currentDate.year, currentDate.month, dayNumber);
    return date.weekday == 7; // 7 = domingo en Flutter
  }

  @override
  Widget build(BuildContext context) {
    final days = getDaysInMonth();
    final firstWeekday = getFirstWeekday();
    final totalCells = firstWeekday + days.length;
    final rows = (totalCells / 7).ceil();
    final totalGridCells = rows * 7;
    
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 1.0,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
      ),
      itemBuilder: (context, index) {
        if (index < firstWeekday || index >= firstWeekday + days.length) {
          return Container();
        }
        
        final dayNumber = days[index - firstWeekday];
        final today = isToday(dayNumber);
        final isDomingo = isSunday(index, dayNumber); // Solo domingos
        final isWeekend = (index % 7 == 5 || index % 7 == 6); // Sábado/Domingo
        
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            gradient: isDomingo
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF00FF41), // Verde neón para domingos
                      Color(0xFF008F1F),
                    ],
                  )
                : today
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.fromARGB(255, 9, 107, 53), 
                          Color.fromARGB(255, 41, 167, 93),
                        ],
                      )
                    : LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(isWeekend ? 0.08 : 0.04),
                          Colors.white.withOpacity(isWeekend ? 0.03 : 0.01),
                        ],
                      ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDomingo || today
                  ? const Color(0xFF00FF41)
                  : const Color(0xFF00FF41).withOpacity(0.2),
              width: isDomingo ? 2 : (today ? 2 : 1),
            ),
            boxShadow: isDomingo
                ? [
                    const BoxShadow(
                      color: Color(0xFF00FF41),
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                  ]
                : today
                    ? [
                        BoxShadow(
                          color: const Color.fromARGB(255, 9, 107, 53).withOpacity(0.5),
                          blurRadius: 8,
                        ),
                      ]
                    : null,
          ),
          child: Stack(
            children: [
              // Efecto de brillo para domingos
              if (isDomingo)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const RadialGradient(
                        colors: [
                          Color(0xFF00FF41),
                          Colors.transparent,
                        ],
                        radius: 1.0,
                      ),
                    ),
                  ),
                ),
              
              // Efecto de brillo para día actual
              if (today && !isDomingo)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: RadialGradient(
                        colors: [
                          const Color.fromARGB(255, 9, 107, 53).withOpacity(0.3),
                          Colors.transparent,
                        ],
                        radius: 1.0,
                      ),
                    ),
                  ),
                ),
              
              // Número del día
              Center(
                child: Text(
                  dayNumber.toString(),
                  style: TextStyle(
                    fontSize: isDomingo ? 18 : (today ? 16 : 14),
                    fontWeight: FontWeight.bold,
                    color: isDomingo || today
                        ? Colors.white // Blanco para domingos y día actual
                        : isWeekend
                            ? const Color(0xFF00FF41).withOpacity(0.8)
                            : const Color(0xFF00FF41).withOpacity(0.9),
                    shadows: isDomingo
                        ? [
                            const Shadow(
                              blurRadius: 8,
                              color: Colors.black,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
              
              // Icono de rayo solo para domingos (en lugar de días específicos)
              if (isDomingo && !today)
                Positioned(
                  top: 2,
                  right: 2,
                  child: Icon(
                    Icons.flash_on,
                    size: 10,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              
              // Indicador de día actual
              if (today)
                Positioned(
                  bottom: 2,
                  left: 2,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00FF41),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00FF41).withOpacity(0.8),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
      itemCount: totalGridCells,
    );
  }
}