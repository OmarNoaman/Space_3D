class Planet {
  final String name;
  final String title;
  final String image;
  final String model;
  final String description;
  final String distance;
  final String gravity;

  Planet({
    required this.name,
    required this.title,
    required this.image,
    required this.model,
    required this.description,
    required this.distance,
    required this.gravity,
  });
}

List<Planet> planetsList = [
  Planet(
    name: "Sun",
    title: "The Sun: Our Solar System's Star",
    image: "assets/sun.png",
    model: "assets/sun.glb",
    description: "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull.",
    distance: "0 km",
    gravity: "274 m/s²",
  ),
  Planet(
    name: "Mercury",
    title: "Mercury: The Closest Planet",
    image: "assets/mercury.png",
    model: "assets/mercury.glb",
    description: "Mercury is the smallest planet in the Solar System and the closest to the Sun. Its orbit around the Sun takes 87.97 Earth days.",
    distance: "57,909,227 km",
    gravity: "3.7 m/s²",
  ),
  Planet(
    name: "Venus",
    title: "Venus: Earth's Toxic Twin",
    image: "assets/venus.png",
    model: "assets/venus.glb",
    description: "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere traps heat, making it the hottest planet.",
    distance: "108,209,072 km",
    gravity: "8.87 m/s²",
  ),
  Planet(
    name: "Earth",
    title: "Earth: Our Blue Marble",
    image: "assets/earth.png",
    model: "assets/earth.glb",
    description: "Earth is the only known planet in the universe that supports life. Its unique atmosphere and liquid water make it our home.",
    distance: "149,598,026 km",
    gravity: "9.81 m/s²",
  ),
  Planet(
    name: "Mars",
    title: "Mars: The Red Planet",
    image: "assets/mars.png",
    model: "assets/mars.glb",
    description: "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere.",
    distance: "227,943,824 km",
    gravity: "3.71 m/s²",
  ),
  Planet(
    name: "Jupiter",
    title: "Jupiter: The Gas Giant",
    image: "assets/jupiter.png",
    model: "assets/jup.glb",
    description: "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium.",
    distance: "778,547,669 km",
    gravity: "24.79 m/s²",
  ),
  Planet(
    name: "Saturn",
    title: "Saturn: The Ringed Planet",
    image: "assets/saturn.png",
    model: "assets/saturn.glb",
    description: "Saturn is best known for its spectacular rings, composed of countless ice particles and rocks. It is a gas giant similar to Jupiter.",
    distance: "1,426,666,422 km",
    gravity: "10.44 m/s²",
  ),
  Planet(
    name: "Uranus",
    title: "Uranus: The Tilted Planet",
    image: "assets/uranus.png",
    model: "assets/uranus.glb",
    description: "Uranus is an ice giant with a unique axial tilt, causing it to seasonly extreme. Its atmosphere is composed primarily of hydrogen and helium.",
    distance: "2,870,990,000 km",
    gravity: "8.69 m/s²",
  ),
  Planet(
    name: "Neptune",
    title: "Neptune: The Distant World",
    image: "assets/neptune.png",
    model: "assets/neptune.glb",
    description: "Neptune is the farthest planet from the Sun and is another ice giant. It is similar to Uranus but is a deeper blue color due to methane.",
    distance: "4,498,252,900 km",
    gravity: "11.15 m/s²",
  ),
];