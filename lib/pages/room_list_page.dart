import 'package:flutter/material.dart';
import '../models/hotel_room.dart';

enum RoomType { single, double, suite }

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double _sliderValue = 400;
  RoomType _room = RoomType.single;
  String? _viewPreference = 'All';

  final Map<String, bool> _facilities = {
    'Wi-Fi': false,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': false,
  };

  final List<HotelRoom> _rooms = [
    HotelRoom(
      name: 'Single Room',
      type: 'single',
      price: 120,
      description: 'Compact single room, Wi-Fi, work desk',
      bedInfo: '1 Single Bed',
      imageUrl:
          'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?auto=format&fit=crop&w=900&q=80',
      facilities: ['Wi-Fi', 'Parking'],
    ),
    HotelRoom(
      name: 'Double Bed Room',
      type: 'double',
      price: 240,
      description: 'Two beds, city view, balcony',
      bedInfo: '2 Single Beds',
      imageUrl:
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=900&q=80',
      facilities: ['Wi-Fi', 'Breakfast', 'Swimming Pool'],
    ),
    HotelRoom(
      name: 'Executive Suite',
      type: 'suite',
      price: 400,
      description: 'Spacious suite with lounge and full amenities',
      bedInfo: '1 King Bed + Lounge',
      imageUrl:
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=900&q=80',
      facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
    ),
  ];

  List<HotelRoom> get _filteredRooms {
    return _rooms.where((room) {
      final matchesPrice = room.price <= _sliderValue;
      final matchesType = room.type == _room.name;
      final matchesFacilities = _facilities.entries
          .where((entry) => entry.value)
          .every((entry) => room.facilities.contains(entry.key));
      return matchesPrice && matchesType && matchesFacilities;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final rooms = _filteredRooms;

    return Scaffold(
      appBar: AppBar(title: const Text('Select Your Room')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Max Price: ${_sliderValue.round()}'),
                    Slider(
                      value: _sliderValue,
                      min: 100,
                      max: 500,
                      divisions: 4,
                      label: '${_sliderValue.round()}',
                      onChanged: (value) {
                        setState(() => _sliderValue = value);
                      },
                    ),
                    const SizedBox(height: 8),
                    const Text('Room Type (SegmentedButton):'),
                    const SizedBox(height: 6),
                    SegmentedButton<RoomType>(
                      segments: const [
                        ButtonSegment(
                          value: RoomType.single,
                          label: Text('Single'),
                          icon: Icon(Icons.bed),
                        ),
                        ButtonSegment(
                          value: RoomType.double,
                          label: Text('Double'),
                        ),
                        ButtonSegment(
                          value: RoomType.suite,
                          label: Text('Suite'),
                        ),
                      ],
                      selected: {_room},
                      onSelectionChanged: (Set<RoomType> s) {
                        setState(() => _room = s.first);
                      },
                    ),
                    const SizedBox(height: 12),
                    const Text('Room View Option (RadioListTile):'),
                    RadioListTile<String>(
                      title: const Text('All'),
                      value: 'All',
                      groupValue: _viewPreference,
                      dense: true,
                      onChanged: (value) {
                        setState(() => _viewPreference = value);
                      },
                    ),
                    RadioListTile<String>(
                      title: const Text('Sea View'),
                      value: 'Sea View',
                      groupValue: _viewPreference,
                      dense: true,
                      onChanged: (value) {
                        setState(() => _viewPreference = value);
                      },
                    ),
                    const SizedBox(height: 8),
                    const Text('Facilities (CheckboxListTile):'),
                    ..._facilities.keys.map((label) {
                      return CheckboxListTile(
                        title: Text(label),
                        value: _facilities[label],
                        controlAffinity: ListTileControlAffinity.leading,
                        dense: true,
                        onChanged: (bool? value) {
                          setState(() {
                            _facilities[label] = value!;
                          });
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (rooms.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'No rooms match your current slider or facility selection.',
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              ...rooms.map((room) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.network(
                        room.imageUrl,
                        height: 150,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 150,
                          color: Colors.blue.shade50,
                          child: const Icon(Icons.king_bed, size: 48),
                        ),
                      ),
                      ListTile(
                        title: Text(
                          room.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(room.description),
                        trailing: Text('\$${room.price.toInt()}/night'),
                      ),
                      ExpansionPanelList(
                        elevation: 0,
                        expansionCallback: (panelIndex, isExpanded) {
                          setState(() {
                            room.isExpanded = isExpanded;
                          });
                        },
                        children: [
                          ExpansionPanel(
                            canTapOnHeader: true,
                            isExpanded: room.isExpanded,
                            headerBuilder: (context, isExpanded) {
                              return const ListTile(
                                title: Text('Bed Information & Facilities'),
                              );
                            },
                            body: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    'Bed Information: ${room.bedInfo}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text('Facilities: ${room.facilities.join(', ')}'),
                                  const SizedBox(height: 10),
                                  ElevatedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            '${room.name} Reserved Successfully!',
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text('Select'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/dashboard');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/login');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.hotel), label: 'Rooms'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}