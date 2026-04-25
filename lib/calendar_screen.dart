import 'package:flutter/material.dart';
import 'widgets/calendar_grid.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _currentDate;
  
  final List<String> _months = [
    'ENERO', 'FEBRERO', 'MARZO', 'ABRIL', 'MAYO', 'JUNIO',
    'JULIO', 'AGOSTO', 'SEPTIEMBRE', 'OCTUBRE', 'NOVIEMBRE', 'DICIEMBRE'
  ];
  
  @override
  void initState() {
    super.initState();
    _currentDate = DateTime(2026, 4);
  }
  
  void _previousMonth() {
    setState(() {
      if (_currentDate.month == 1) {
        _currentDate = DateTime(_currentDate.year - 1, 12);
      } else {
        _currentDate = DateTime(_currentDate.year, _currentDate.month - 1);
      }
    });
  }
  
  void _nextMonth() {
    setState(() {
      if (_currentDate.month == 12) {
        _currentDate = DateTime(_currentDate.year + 1, 1);
      } else {
        _currentDate = DateTime(_currentDate.year, _currentDate.month + 1);
      }
    });
  }
  
  void _showMonthPicker() {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true, // Permite que el bottom sheet sea scrollable
    builder: (context) => DraggableScrollableSheet(
      initialChildSize: 0.6, // Tamaño inicial del 60% de la pantalla
      minChildSize: 0.5,
      maxChildSize: 0.8,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF1A2A0A),
                Color(0xFF0A1A00),
              ],
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            border: Border.all(
              color: const Color(0xFF00FF41).withOpacity(0.3),
              width: 2,
            ),
          ),
          child: Column(
            children: [
              // Handle indicator (barra para arrastrar)
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF00FF41).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 8),
                    Text(
                      'SELECCIONAR UN MES',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        color: Color(0xFF00FF41),
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(width: 8),
                  ],
                ),
              ),

              Expanded(
                child: GridView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 2.2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemCount: 12,
                  itemBuilder: (context, index) {
                    final isCurrentMonth = _currentDate.month == index + 1;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _currentDate = DateTime(2026, index + 1);
                        });
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: isCurrentMonth
                              ? const LinearGradient(
                                  colors: [Color(0xFF00FF41), Color(0xFF008F1F)],
                                )
                              : LinearGradient(
                                  colors: [
                                    const Color(0xFF00FF41).withOpacity(0.1),
                                    const Color(0xFF008F1F).withOpacity(0.05),
                                  ],
                                ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isCurrentMonth
                                ? const Color(0xFF00FF41)
                                : const Color(0xFF00FF41).withOpacity(0.3),
                            width: isCurrentMonth ? 2 : 1,
                          ),
                          boxShadow: isCurrentMonth
                              ? [
                                  BoxShadow(
                                    color: const Color(0xFF00FF41).withOpacity(0.4),
                                    blurRadius: 8,
                                  )
                                ]
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _months[index],
                          style: TextStyle(
                            color: isCurrentMonth
                                ? Colors.black
                                : const Color(0xFF00FF41).withOpacity(0.8),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    ),
  );
}
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [
              Color(0xFF1A2A0A), // Verde muy oscuro
              Color(0xFF000000), // Negro puro
              Color(0xFF000000),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header estilo Monster
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF00FF41),
                      Color(0xFF008F1F),
                      Color(0xFF003300),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.black,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00FF41).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Botón mes anterior
                    _buildNavButton(Icons.chevron_left, _previousMonth),
                    
                    // Mes y año
                    GestureDetector(
                      onTap: _showMonthPicker,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(width: 12),
                              Text(
                                '${_months[_currentDate.month - 1]} ${_currentDate.year}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                  color: Colors.black,
                                  shadows: [
                                    Shadow(
                                      blurRadius: 5,
                                      color: Color(0xFF00FF41),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                            ],
                          ),
                          const SizedBox(height: 4),
                        ],
                      ),
                    ),
                    
                    // Botón mes siguiente
                    _buildNavButton(Icons.chevron_right, _nextMonth),
                  ],
                ),
              ),
              
              // Días de la semana estilo Monster
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF00FF41).withOpacity(0.05),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: const Color(0xFF00FF41).withOpacity(0.3),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildDayHeader('LUN'),
                    _buildDayHeader('MAR'),
                    _buildDayHeader('MIÉ'),
                    _buildDayHeader('JUE'),
                    _buildDayHeader('VIE'),
                    _buildDayHeader('SÁB'),
                    _buildDayHeader('DOM'),
                  ],
                ),
              ),
              
              // Grid de fechas Monster
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: const Color(0xFF00FF41).withOpacity(0.3),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00FF41).withOpacity(0.2),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: CalendarGrid(currentDate: _currentDate),
                  ),
                ),
              ),
              
              // Footer Monster
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: const Color(0xFF00FF41),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00FF41).withOpacity(0.8),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildNavButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: const Color(0xFF00FF41),
            width: 1.5,
          ),
        ),
        child: Icon(icon, color: const Color(0xFF00FF41), size: 28),
      ),
    );
  }
  
  Widget _buildDayHeader(String day) {
    return Container(
      width: 40,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF00FF41),
            Color(0xFF008F1F),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00FF41).withOpacity(0.5),
            blurRadius: 5,
          ),
        ],
      ),
      child: Text(
        day,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: Colors.black,
          letterSpacing: 1,
        ),
      ),
    );
  }
}