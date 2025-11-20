/// Widget per l'aggiunta di nuovi todo alla lista.
/// 
/// Questo widget fornisce un'interfaccia utente composta da:
/// - Un campo di testo per inserire il titolo del nuovo todo
/// - Un pulsante per confermare l'aggiunta
/// 
/// Utilizza GraphQL Mutation per inviare il nuovo todo al server.
/// Il widget è stateful per gestire lo stato del TextField.
library;

import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import '../data/mutations.dart';

/// Widget stateful per l'aggiunta di nuovi todo.
/// 
/// La natura stateful è necessaria per gestire il [TextEditingController]
/// che mantiene il testo inserito dall'utente nel campo di input.
class AddTodoWidget extends StatefulWidget {
  /// Costruttore const per ottimizzazioni di performance.
  const AddTodoWidget({super.key});

  @override
  State<AddTodoWidget> createState() => _AddTodoWidgetState();
}

/// Stato privato per [AddTodoWidget].
/// 
/// Gestisce:
/// - Il controller del TextField per leggere e pulire l'input
/// - La logica di esecuzione della mutation GraphQL
class _AddTodoWidgetState extends State<AddTodoWidget> {
  /// Controller per il TextField di input.
  /// 
  /// Utilizzato per:
  /// - Leggere il testo inserito dall'utente
  /// - Pulire il campo dopo l'aggiunta di un todo
  final TextEditingController controller = TextEditingController();

  /// Costruisce l'interfaccia utente del widget.
  /// 
  /// Utilizza il widget [Mutation] di graphql_flutter per gestire
  /// l'esecuzione della mutation di aggiunta todo.
  @override
  Widget build(BuildContext context) {
    return Mutation(
      options: MutationOptions(
        // Specifica la mutation GraphQL da eseguire
        document: gql(addTodoMutation),
        
        // Callback eseguito quando la mutation completa con successo
        onCompleted: (_) {
          // Pulisce il campo di testo dopo l'aggiunta
          // Non è necessario refetch manuale: il polling della Query
          // nella TodoListPage si occupa di aggiornare automaticamente la lista
          controller.clear();
        },
      ),
      
      // Builder che fornisce la funzione per eseguire la mutation
      builder: (runMutation, result) {
        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // Campo di testo espandibile per il titolo del todo
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    labelText: "Nuovo Todo",
                  ),
                  // Permette di premere Enter per aggiungere il todo
                  onSubmitted: (value) {
                    final text = value.trim();
                    if (text.isEmpty) return;
                    runMutation({"title": text});
                  },
                ),
              ),
              
              // Pulsante per aggiungere il todo
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  // Ottiene il testo e rimuove gli spazi iniziali/finali
                  final text = controller.text.trim();
                  
                  // Valida che il testo non sia vuoto
                  if (text.isEmpty) return;

                  // Esegue la mutation GraphQL con il titolo come variabile
                  runMutation({"title": text});
                },
              ),
            ],
          ),
        );
      },
    );
  }
  
  /// Pulisce le risorse quando il widget viene rimosso dall'albero.
  /// 
  /// È importante chiamare dispose() sul TextEditingController per
  /// evitare memory leak.
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
