class Author {
  final String name;
  final String genre;
  final String mostPopularBook;
  final double rating;
  final String imageAuthorUrl;
  final String description;

  Author({
    required this.name,
    required this.genre,
    required this.mostPopularBook,
    required this.rating,
    required this.imageAuthorUrl,
    required this.description,
  });
}

List<Author> authors = [
  Author(
    name: "Myles Munroe",
    genre: "Spiritual & Religious",
    mostPopularBook: 'In pursuit of Purpose',
    rating: 4.8,
    imageAuthorUrl: "assets/images/myles_munroe.jpg",
    description:"Dr. Myles Munroe was a Bahamian pastor, author, and speaker known for teaching leadership, purpose, and Kingdom principles worldwide.",
  ),
  Author(
    name: "Bishop David O",
    genre: "Spiritual & Religious",
    mostPopularBook: 'Satan Get Lost',
    rating: 4.8,
    imageAuthorUrl: "assets/images/David-oyedepo.jpg",
    description: "Bishop David Oyedepo is a Nigerian pastor, author, and founder of the Living Faith Church Worldwide, also known as Winners' Chapel. He is one of the most influential and successful pastors in Africa, known for his prosperity gospel and faith-based teachings.",
  ),
  Author(
    name: "brian tracey",
    genre: "Fantasy",
    mostPopularBook: 'Harry Potter and the Sorcerer\'s Stone',
    rating: 4.9,
    imageAuthorUrl: "assets/images/brian tracy.jpeg",
    description: "Brian Tracy is a Canadian-American motivational speaker, author, and entrepreneur. He is one of the most renowned experts in the fields of personal development, sales, and business." ,
  ),
  Author(
    name: "Malcolm Gladwell",
    genre: "Non-Fiction",
    mostPopularBook: 'Eat that Frog',
    rating: 3.8,
    imageAuthorUrl: "assets/images/malcolm_gladwell.jpg",
    description: "Malcolm Gladwell is a Canadian journalist, author, and public speaker. He is known for his thought-provoking and insightful writings on social sciences, psychology, and culture.",
  ),
  Author(
    name: "Jules Verne",
    genre: "Adventure",
    mostPopularBook: 'Twenty Thousand Leagues Under the Sea',
    rating: 4.8,
    imageAuthorUrl: "assets/images/Jules Verne.jpeg",
    description:"Jules Verne was a French novelist, poet, and playwright, best known for his Voyages extraordinaires, a series of bestselling adventure novels that combined science, technology, and exploration. He's often considered the father of science fiction, and his works have been widely popular and influential. Verne was born on February 8, 1828, in Nantes, France, and his writing career spanned over four decades, during which he wrote numerous novels, plays, and short stories. Some of his most famous works include Journey to the Center of the Earth, Twenty Thousand Leagues Under the Seas, and Around the World in Eighty Days. Verne's writing was known for its meticulous research, imaginative storytelling, and predictions of future scientific and technological advancements.¹" ,
  ),
  Author(
    name: "Mark Lawrence",
    genre: "Fantasy",
    mostPopularBook: 'Prince of Thorns',
    rating: 4.7,
    imageAuthorUrl: "assets/images/mark_lawrence.jpg",
    description:"Mark Lawrence is a British fantasy author known for dark, gritty novels with complex characters and moral ambiguities, writing series like The Broken Empire and The Book of the Ancestor. His stories are immersive, thought-provoking, and emotionally charged, exploring human nature's depths. With vivid world-building and relatable protagonists always. His writing style is unique, engaging, and often unpredictable, leaving readers eager for more of his compelling stories and characters." ,
  ),
];

// Functions to manage authors list
void addAuthor(Author author) {
  authors.add(author);
}

void editAuthor(int index, Author updatedAuthor) {
  if (index >= 0 && index < authors.length) {
    authors[index] = updatedAuthor;
  }
}

void deleteAuthor(int index) {
  if (index >= 0 && index < authors.length) {
    authors.removeAt(index);
  }
}
