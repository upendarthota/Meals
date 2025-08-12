// import 'package:flutter/material.dart';
// import 'package:meals/data/dummy_data.dart';
// import 'package:meals/screens/categories.dart';
// import 'package:meals/screens/filters.dart';
// import 'package:meals/screens/meals.dart';
// import 'package:meals/models/meal.dart';
// import 'package:meals/widgets/main_drawer.dart';
// import 'package:meals/models/category.dart';

// const kInitialFilters = {
//   Filter.glutenFree: false,
//   Filter.lactoseFree: false,
//   Filter.vegetarian: false,
//   Filter.vegan: false,
// };

// class TabsScreen extends StatefulWidget {
//   const TabsScreen({super.key});

//   @override
//   State<TabsScreen> createState() => _TabsScreenState();
// }

// class _TabsScreenState extends State<TabsScreen> {
//   int _selectedPageIndex = 0;
//   List<Meal> _selectedFilters = [];
//   List<Meal> _favoriteMeals = [];
//   Map<Filters, bool> _filters = kInitialFilters.cast<Filters, bool>();
//   void _showInfoMessage(String message) {
//     ScaffoldMessenger.of(context).clearSnackBars();
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
//     );
//   }

//   void _toggleMealFavouriteStatus(Meal meal) {
//     final isExisting = _favoriteMeals.contains(meal);
//     if (isExisting) {
//       setState(() {
//         _favoriteMeals.remove(meal);
//       });
//       _showInfoMessage('Meal removed from favorites');
//     } else {
//       setState(() {
//         _favoriteMeals.add(meal);
//       });
//       _showInfoMessage("Meal added to favorites");
//     }
//   }

//   void _selectPage(int index) {
//     setState(() {
//       _selectedPageIndex = index;
//     });
//   }

//   void _setScreen(String identifier) async {
//     Navigator.of(context).pop();

//     if (identifier == 'filters') {
//       final result = await Navigator.of(context).push<Map<Filters, bool>>(
//         MaterialPageRoute(builder: (context) => FilterScreen(currentFilters:_selectedFilters)),
//       );
//       setState(() {
//         _selectedFilters = (result ?? kInitialFilters) as List<Meal>;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final availableMeals = dummyMeals.where((meal) {
//       if (_selectedFilters[Filter.glutenFree] && !meal.isGlutenFree) {
//         return false;
//       }
//       if (_selectedFilters[Filter.lactoseFree] && !meal.isLactoseFree) {
//         return false;
//       }
//       if (_selectedFilters[Filter.vegetarian] && !meal.isVegetarian) {
//         return false;
//       }
//       if (_selectedFilters[Filter.vegan] && !meal.isVegan) {
//         return false;
//       }
//       return true;
//     }).toList();

//     Widget activePage = CategoriesScreen(
//       onToggleFavorite: _toggleMealFavouriteStatus,
//       availableMeals: availableMeals,
//     );
//     var activePageTitle = "Categories";
//     if (_selectedPageIndex == 1) {
//       activePage = MealsScreen(
//         meals: _favoriteMeals,
//         onToggleFavourite: _toggleMealFavouriteStatus,
//       );
//       activePageTitle = "Favourites";
//     }

//     return Scaffold(
//       appBar: AppBar(title: Text(activePageTitle)),
//       drawer: MainDrawer(onSelectScreen: _setScreen),
//       body: activePage,
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedPageIndex,
//         onTap: _selectPage,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.set_meal),
//             label: 'Categories',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite),
//             label: 'Favorites',
//           ),
//         ],
//       ),
//     );
//   }
// }

// class Filter {
//   static const glutenFree = 'glutenFree';
//   static const lactoseFree = 'lactoseFree';
//   static const vegetarian = 'vegetarian';
//   static const vegan = 'vegan';

// }

// // class Filters {
// //   static const glutenFree = 'glutenFree';
// //   static const lactoseFree = 'lactoseFree';
// //   static const vegetarian = 'vegetarian';
// //   static const vegan = 'vegan';
// // }
import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/screens/categories.dart';
import 'package:meals/screens/filters.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/widgets/main_drawer.dart';
 
// Filter keys
// enum Filter {
//   glutenFree,
//   lactoseFree,
//   vegetarian,
//   vegan,
// }
const kInitialFilters = {
  Filters.glutenFree: false,
  Filters.lactoseFree: false,
  Filters.vegetarian: false,
  Filters.vegan: false,
};
 class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;
  List<Meal> _favoriteMeals = [];
  Map<Filters, bool> _selectedFilters = Map.from(kInitialFilters);

  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  void _toggleMealFavouriteStatus(Meal meal) {
    final isExisting = _favoriteMeals.contains(meal);
    if (isExisting) {
      setState(() {
        _favoriteMeals.remove(meal);
      });
      _showInfoMessage('Meal removed from favorites');
    } else {
      setState(() {
        _favoriteMeals.add(meal);
      });
      _showInfoMessage("Meal added to favorites");
    }
  }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();

    if (identifier == 'Filters') {
      final result = await Navigator.of(context).push<Map<Filters, bool>>(
        MaterialPageRoute(
          builder: (context) => FilterScreen(currentFilters: _selectedFilters),
        ),
      );
      if (result != null) {
        setState(() {
          _selectedFilters = result;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
   final availableMeals = dummyMeals.where((meal) {
  if (_selectedFilters[Filters.glutenFree]! && !meal.isGlutenFree) {
    return false;
  }
  if (_selectedFilters[Filters.lactoseFree]! && !meal.isLactoseFree) {
    return false;
  }
  if (_selectedFilters[Filters.vegetarian]! && !meal.isVegetarian) {
    return false;
  }
  if (_selectedFilters[Filters.vegan]! && !meal.isVegan) {
    return false;
  }
  return true;
}).toList();

    Widget activePage = CategoriesScreen(
      onToggleFavorite: _toggleMealFavouriteStatus,
      availableMeals: availableMeals,
    );
    var activePageTitle = "Categories";

    if (_selectedPageIndex == 1) {
      activePage = MealsScreen(
        meals: _favoriteMeals,
        onToggleFavourite: _toggleMealFavouriteStatus,
      );
      activePageTitle = "Favourites";
    }

    return Scaffold(
      appBar: AppBar(title: Text(activePageTitle)),
      drawer: MainDrawer(onSelectScreen: _setScreen),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _selectPage,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}

 