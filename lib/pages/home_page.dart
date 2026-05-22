import 'package:flutter/material.dart';
import '../models/participant.dart';
import '../services/api_service.dart';
import '../widgets/main_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Participant> participants = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });
    try {
      final fetchedParticipants = await ApiService.fetchParticipants();
      setState(() {
        participants = fetchedParticipants;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Gagal memuat data: $e';
        isLoading = false;
      });
    }
  }

  void _showFormDialog({Participant? participant, int? index}) {
    final bool isEdit = participant != null;

    final nameController = TextEditingController(text: isEdit ? participant.name : '');
    final roleController = TextEditingController(text: isEdit ? participant.role : '');
    bool isReadyStatus = isEdit ? participant.isReady : false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            bool isSubmitting = false;

            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              backgroundColor: const Color(0xFF1E1E1E),
              title: Text(isEdit ? 'Edit Peserta' : 'Tambah Peserta Baru', style: const TextStyle(color: Colors.orange)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'Nama Lengkap',
                        hintText: 'Masukkan nama...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        filled: true,
                        fillColor: const Color(0xFF2C2C2C),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: roleController,
                      decoration: InputDecoration(
                        labelText: 'Peran di Rombongan',
                        hintText: 'Contoh: Leader / Member / Sweeper',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        filled: true,
                        fillColor: const Color(0xFF2C2C2C),
                      ),
                    ),
                    const SizedBox(height: 15),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Motor Siap Touring?'),
                      value: isReadyStatus,
                      activeColor: Colors.orange,
                      onChanged: (bool? value) {
                        setDialogState(() {
                          isReadyStatus = value ?? false;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                if (isSubmitting)
                  const Padding(
                    padding: EdgeInsets.only(right: 16.0),
                    child: CircularProgressIndicator(color: Colors.orange),
                  )
                else ...[
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal', style: TextStyle(color: Colors.grey)),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () async {
                      if (nameController.text.isNotEmpty && roleController.text.isNotEmpty) {
                        setDialogState(() => isSubmitting = true);

                        final newParticipant = Participant(
                          id: isEdit ? participant.id : null,
                          name: nameController.text,
                          role: roleController.text,
                          isReady: isReadyStatus,
                        );

                        try {
                          if (isEdit) {
                            final updated = await ApiService.updateParticipant(newParticipant);
                            setState(() {
                              participants[index!] = updated;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Peserta diperbarui (Mock API)')));
                          } else {
                            final added = await ApiService.addParticipant(newParticipant);
                            setState(() {
                              participants.add(added);
                            });
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Peserta ditambahkan (Mock API)')));
                          }
                          Navigator.pop(context);
                        } catch (e) {
                          setDialogState(() => isSubmitting = false);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
                        }
                      }
                    },
                    child: const Text('Simpan', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ],
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _deleteParticipant(int index) async {
    final participant = participants[index];
    if (participant.id == null) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator(color: Colors.orange)),
    );

    try {
      await ApiService.deleteParticipant(participant.id!);
      Navigator.pop(context);

      setState(() {
        participants.removeAt(index);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Peserta berhasil dihapus (Mock API)')),
      );
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menghapus: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Peserta Touring', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      drawer: const MainDrawer(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(errorMessage, style: const TextStyle(color: Colors.redAccent)),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: _fetchData,
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                        child: const Text('Coba Lagi', style: TextStyle(color: Colors.black)),
                      )
                    ],
                  ),
                )
              : RefreshIndicator(
                  color: Colors.orange,
                  backgroundColor: const Color(0xFF1E1E1E),
                  onRefresh: _fetchData,
                  child: participants.isEmpty
                      ? ListView(
                          children: const [
                            SizedBox(height: 300),
                            Center(child: Text('Belum ada data peserta')),
                          ],
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(10),
                          itemCount: participants.length,
                          itemBuilder: (context, index) {
                            final p = participants[index];
                            return Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              color: const Color(0xFF1E1E1E),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(12),
                                leading: CircleAvatar(
                                  radius: 25,
                                  backgroundColor: p.role.toLowerCase().contains('leader') 
                                      ? Colors.orange 
                                      : const Color(0xFF333333),
                                  child: const Icon(Icons.sports_motorsports, color: Colors.white, size: 28),
                                ),
                                title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: Text('ID: ${p.id ?? '-'} | Peran: ${p.role}'),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      p.isReady ? Icons.check_circle : Icons.warning,
                                      color: p.isReady ? Colors.green : Colors.red,
                                      size: 24,
                                    ),
                                    const SizedBox(width: 8),
                                    IconButton(
                                      icon: const Icon(Icons.edit_document, color: Colors.blueAccent),
                                      onPressed: () => _showFormDialog(participant: p, index: index),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_sweep, color: Colors.redAccent),
                                      onPressed: () => _deleteParticipant(index),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.orange,
        onPressed: () => _showFormDialog(),
        icon: const Icon(Icons.add, color: Colors.black),
        label: const Text('Peserta', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
    );
  }
}