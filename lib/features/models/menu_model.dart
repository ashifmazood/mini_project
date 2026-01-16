import 'package:flutter/foundation.dart';

class MenuModel {
  String item_name;
  String photo;

  String rs;
  String details;
  String item_type;
  MenuModel({required this.item_name,required this.photo,required this.rs,required this.details,required this.item_type});
}

List<MenuModel>menu_data=[
  MenuModel(item_name: 'Burgur', photo: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTsc4LfRPueW2wznwHi0M0CiO23vDoTuqsT6g&s', rs: '250', details: "The document provides information about KFC's marketing strategies and target market. It discusses KFC's history, product lines, values, goals, segmentation of the Indian market based on demographics, behavior, and geography. The target market includes both genders, all income levels above age 15, and people of all occupations and education levels.",item_type: 'Breakfast' ),
  MenuModel(item_name: 'Piza', photo: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfzoPz9OoerLz84Oe-ibQsSZVmTyd4DpjHhw&s', rs: '279', details: "The author has an addiction to pizza, especially the pizza from Papa's restaurant in his hometown of Cabimas, Venezuela. He describes eating two large pizzas in one night at Papa's, despite knowing it will give him a stomachache. Specifically, the author's favorite pizza is sausage and pepperoni due to its size, smell, and first bite, which transports him to 'heaven.' Now living in the United States, the author is trying different pizza places but remains convinced the best pizza is from Papa's near his childhood home", item_type: 'Breakfast'),
  MenuModel(item_name: 'Chikken Manthi', photo: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQjBldVLeyRYpen_A7rM9YEJBjnkIcUf6toMw&s', rs: '195', details: 'Methi Chicken is an Indian curried dish of chicken cooked with onions, spices, herbs, tomatoes and yogurt. This mildly flavored delicious dish is healthy, easy to make and goes well with plain Basmati rice, Jeera Rice, Ghee Rice, Paratha, roti & Naan. It also goes well with brown rice, quinoa and soft cooked millets. Methi chicken gets done under 50 minutes. ', item_type: 'Lunch')
];

// List<MenuModel>new_luanch =[
//   MenuModel(item_name: 'Crispy Burggur', photo: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQOALOV8_F-dOhHeseuCiGeL7tMOoNejBMaw&s', rs: '300', details: '', item_type: '')
// ];