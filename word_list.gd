extends Node

func get_random_list() -> Array[String]:
	return [ESSEN, TIERE, NAMEN, MUSIKGENRES, FARBEN].pick_random()

const MUSIKGENRES : Array[String] = [
	"Pop",
	"Rock",
	"Rap",
	"HipHop",
	"Jazz",
	"Country",
	"Reggae",
	"Techno",
	"Klassik",
	"Metal",
	"Schlager",
	"Blues",
	"Disco",
	"Punk",
	"Folk",
	"House",
	"Funk",
	"Indie",
	"Dubstep",
	"Trance",
	"Soul",
	"Latin",
	"Electro",
	"Filmmusik",
	"Oper"
]

const FARBEN : Array[String] = [
	"Rot",
	"Blau",
	"Gruen",
	"Gelb",
	"Schwarz",
	"Weiss",
	"Orange",
	"Lila",
	"Rosa",
	"Braun",
	"Grau",
	"Tuerkis",
	"Violett",
	"Beige",
	"Gold",
	"Silber",
	"Hellblau",
	"Dunkelblau",
	"Hellgruen",
	"Dunkelgruen",
	"Dunkelrot",
	"Creme",
	"Mintgruen",
	"Koralle",
	"Bordeaux",
	"Magenta"
]

const TIERE : Array[String] =  [
	"Hund", "Katze", "Pferd", "Kuh", "Schaf", "Ziege", "Schwein", "Huhn",
	"Ente", "Gans", "Maus", "Ratte", "Hase", "Fuchs", "Wolf", "Baer",
	"Hirsch", "Reh", "Loewe", "Tiger", "Elefant", "Affe", "Zebra", "Giraffe",
	"Kamel", "Panda", "Koala", "Igel", "Frosch", "Schlange", "Eidechse",
	"Schildkroete", "Adler", "Eule", "Spatz", "Papagei", "Pinguin", "Delfin",
	"Wal", "Hai", "Krokodil", "Nashorn", "Nilpferd", "Kanguru", "Eichhoernchen",
	"Dachs", "Otter", "Biber", "Waschbaer", "Luchs", "Wildschwein", "Marder",
	"Storch", "Schwan", "Falke", "Rabe", "Kranich", "Flamingo", "Pelikan",
	"Pfau", "Taube", "Kaefer", "Biene", "Wespe", "Ameise", "Schmetterling",
	"Libelle", "Spinne", "Schnecke", "Wurm", "Qualle", "Krabbe", "Hummer",
	"Muschel", "Seehund", "Robbe", "Fledermaus", "Maulwurf", "Hamster",
	"Meerschweinchen", "Esel", "Maultier", "Truthahn", "Wachtel", "Lama",
	"Alpaka", "Gazelle", "Leopard", "Gepard", "Hyaene", "Puma", "Kojote",
	"Fasan", "Specht", "Kuckuck", "Kondor", "Orca", "Forelle", "Lachs"
]

const NAMEN : Array[String] =  [
	"Anna", "Emma", "Mia", "Lena", "Lea", "Lina", "Lisa", "Nina", "Mara",
	"Laura", "Julia", "Sarah", "Sofia", "Marie", "Lara", "Ella", "Mila",
	"Tom", "Ben", "Leon", "Luca", "Paul", "Max", "Finn", "Noah", "Jonas",
	"Tim", "Felix", "Luis", "Jan", "Erik", "Oskar", "Emil", "David",
	"Alex", "Milan", "Anton", "Theo", "Jakob", "Moritz", "Amira", "Maja",
	"Ida", "Clara", "Mira", "Jana", "Nora", "Elisa", "Marlene", "Alina",
	"Theresa", "Helena", "Frida", "Lotte", "Paula", "Luisa", "Marlon",
	"Benno", "Mats", "Till", "Jannik", "Nico", "Simon", "Malik", "Juri",
	"Ruben", "Fabio", "Robin", "Kai", "Lennard", "Kilian", "Florian",
	"Martin", "Tobias", "Stefan", "Peter", "David", "Miriam", "Rosa",
	"Eva", "Lilly", "Tina", "Mona", "Ayla", "Kira", "Sina", "Mina",
	"Jule", "Alma", "Anni", "Selma", "Matti", "Ole", "Levi", "Keno",
	"Jasper", "Aron", "Bruno", "Hannes", "Nils", "Rico", "Samuel"
]

const ESSEN : Array[String] =  [
	"Brot", "Kuchen", "Apfel", "Birne", "Banane", "Orange", "Zitrone",
	"Erdbeere", "Kirsche", "Melone", "Kartoffel", "Tomate", "Gurke", "Salat",
	"Karotte", "Zwiebel", "Mais", "Reis", "Nudel", "Pizza", "Suppe", "Kaese",
	"Joghurt", "Butter", "Ei", "Honig", "Schokolade", "Keks", "Marmelade",
	"Pfannkuchen", "Wurst", "Fisch", "Pommes", "Muesli", "Traube", "Pfirsich",
	"Paprika", "Erbse", "Bohne", "Kakao", "Kiwi", "Ananas", "Mango", "Pflaume",
	"Aprikose", "Himbeere", "Brombeere", "Heidelbeere", "Mandarine", "Kokos",
	"Avocado", "Spinat", "Brokkoli", "Blumenkohl", "Kuerbis", "Lauch",
	"Sellerie", "Rettich", "Radieschen", "Knoblauch", "Pilz", "Linsen",
	"Kichererbse", "Hafer", "Weizen", "Maisbrot", "Toast", "Brezel", "Broetchen",
	"Croissant", "Waffel", "Donut", "Eis", "Pudding", "Pudding", "Gulasch",
	"Lasagne", "Burger", "Hotdog", "Wrap", "Taco", "Sushi", "Quark",
	"Sahne", "Pfeffer", "Salz", "Zucker", "Mehl", "Oel", "Essig", "Senf",
	"Ketchup", "Mayo", "Sirup", "Limo", "Tee", "Kaffee", "Wasser", "Saft"
]
