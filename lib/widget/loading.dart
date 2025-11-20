/// Widget riutilizzabile per la visualizzazione di uno stato di caricamento.
/// 
/// Questo widget fornisce un modo consistente per mostrare all'utente che
/// un'operazione è in corso. Centralizza la visualizzazione dell'indicatore
/// di progresso in tutta l'applicazione.
library;

import 'package:flutter/material.dart';

/// Widget stateless che mostra un indicatore di caricamento circolare centrato.
/// 
/// Utilizzato per indicare operazioni asincrone in corso come:
/// - Caricamento di dati dal server
/// - Esecuzione di mutation GraphQL
/// - Qualsiasi altra operazione che richiede attesa
/// 
/// Esempio di utilizzo:
/// ```dart
/// if (result.isLoading) {
///   return const LoadingWidget();
/// }
/// ```
/// 
/// Il widget utilizza [CircularProgressIndicator] che si adatta automaticamente
/// allo stile della piattaforma (Material Design su Android/Web, Cupertino su iOS).
class LoadingWidget extends StatelessWidget {
  /// Costruttore const per ottimizzazioni di performance.
  /// 
  /// Essendo stateless e const, questo widget può essere riutilizzato
  /// efficacemente senza creare nuove istanze.
  const LoadingWidget({super.key});

  /// Costruisce l'interfaccia utente dell'indicatore di caricamento.
  /// 
  /// Ritorna un [Center] widget contenente un [CircularProgressIndicator]
  /// che mostra un'animazione di caricamento circolare.
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
