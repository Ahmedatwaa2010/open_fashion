class CategoryModel {
  final String image;
  final String title;

  CategoryModel({required this.image, required this.title});

  static List<CategoryModel> categorys =[

    CategoryModel(image: "assets/cover/cover3.png", title: "Black collection"),
    CategoryModel(image: "assets/cover/cover2.png", title: "HAE BY HAEKIM"),
    CategoryModel(image: "assets/cover/cover1.png", title: "October collection"),


  ];

}

