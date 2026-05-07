import 'package:flutter/material.dart';
import '../../../../utils/my_colors.dart';
import 'client_products_list_controller.dart';

class DateTimeSelectionPageFavorite extends StatefulWidget {
  @override
  _DateTimeSelectionPageFavoriteState createState() =>
      _DateTimeSelectionPageFavoriteState();
}

class _DateTimeSelectionPageFavoriteState
    extends State<DateTimeSelectionPageFavorite> {
  ClientProductsListController _con = new ClientProductsListController();
  DateTime selectedDateTime = DateTime.now();
  List<String> availableHours = ['5:00', '6:00', '7:00', '8:00'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Selecciona un Rol'),
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                MyColors.primaryOpacityColor,
                MyColors.primaryColorDark,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Fecha y Hora Seleccionads:',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              '${selectedDateTime.toLocal()}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                _showDateTimePicker();
              },
              child: Text('Seleccionar Fecha y Hora'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: (){
                EnviarDatos();
              },
              child: Text('Enviar Datos'),
            ),
          ],
        ),
      ),
    );
  }

  void _submitData() {
    // Llama a la función del controlador con los datos seleccionados
    _con.obtenerCanchasDisponibles(selectedDateTime);
  }

  void _showDateTimePicker() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDateTime,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String? selectedHour = await _showHourPicker();

      if (selectedHour != null) {
        setState(() {
          selectedDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            int.parse(selectedHour.split(':')[0]),
            int.parse(selectedHour.split(':')[1]),
          );
        });
      }
    }
  }

  void EnviarDatos() async{

  }

  Future<String?> _showHourPicker() async {
    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Seleccionar Hora'),
          content: SingleChildScrollView(
            child: ListBody(
              children: availableHours
                  .map((hour) => ListTile(
                title: Text(hour),
                onTap: () {
                  Navigator.of(context).pop(hour);
                },
              ))
                  .toList(),
            ),
          ),
        );
      },
    );
  }
}
