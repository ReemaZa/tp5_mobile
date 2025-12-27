# TP 5 Mobile – Flutter
## MVVM & BLoC – Gestion d’état


##  Partie 1 : MVVM

### Principe
Le pattern **MVVM (Model – View – ViewModel)** sépare :
- les données (Model)
- la logique métier et l’état (ViewModel)
- l’interface utilisateur (View)

### Implémentation
- `QuoteViewModel` étend `ChangeNotifier`
- L’état est géré dans le ViewModel
- `notifyListeners()` permet de mettre à jour automatiquement la vue
- La vue consomme le ViewModel via `ChangeNotifierProvider` et `context.watch`

La logique métier est totalement séparée de l’interface utilisateur.

---

##  Partie 2 : BLoC

### Principe
L’architecture **BLoC (Business Logic Component)** repose sur un flux unidirectionnel :

UI → Event → Bloc → State → UI


### Implémentation
- **Event** : action déclenchée par l’utilisateur (`FetchQuotesEvent`)
- **Bloc** :
    - reçoit les événements
    - appelle le repository
    - émet des états
- **State** :
    - représente l’état de l’écran (initial, loading, loaded, error)
- **Vue** :
    - écoute les états via `BlocBuilder`
    - déclenche les événements via un bouton

 Aucun `setState()` n’est utilisé.

---

## Navigation

Un écran d’accueil (`HomeView`) permet de choisir :
- la version **MVVM**
- la version **BLoC**

Cela permet une comparaison claire entre les deux approches.

---

## Conclusion

Dans ce TP, deux architectures de gestion d’état en Flutter ont été implementés : **MVVM** et **BLoC**.  
La version MVVM utilise `ChangeNotifier` pour gérer l’état et notifier automatiquement la vue lors des changements.  
La version BLoC repose sur un flux unidirectionnel basé sur des événements et des états, offrant une meilleure séparation des responsabilités.

L’architecture BLoC est plus adaptée aux applications complexes grâce à sa structure claire et prévisible, tandis que MVVM reste une solution simple et efficace pour des applications de taille moyenne.  

---