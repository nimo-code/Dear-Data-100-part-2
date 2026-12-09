


Song[] songs = new Song[100]; // This array will store each song 

// helps to build song object using CSV

void setup() {
  size(1200, 700);
  String[] lines = loadStrings("songs.csv");

  for (int i = 0; i < 100; i++) {
    String[] p = split(lines[i + 1], ',');
    float after = -1;
    if (!p[5].equals("")) {
      after = float(p[5]);
    }
    songs[i] = new Song(int(p[0]), int(p[1]), p[2], p[3], float(p[4]), after, p[6].equals("true"), p[10], p[12]);
  }
}
// visual aspects

void draw() {
  background(30);
   
  fill(255);
  textSize(24);
  text("Which genre of music boosts my mood best?", 50, 60);
  textSize(14);
  text("Each fader is one song. Hip hop lifted had the most peaks(12/29 songs)", 50, 90);

  int hover = -1;
  float lastPeakX = -1;
  float lastPeakY = -1;
  for (int i = 0; i < 100; i++) {
    float x = 50 + i * 11;
    if (i > 0 && songs[i].date != songs[i - 1].date) {
      stroke(120);
      strokeWeight(1);
      line(x - 5, 130, x - 5, 570);
    }
    songs[i].display(x);
    if (songs[i].moodA >= 7) {
      float peakY = map(songs[i].moodA, 0, 10, 550, 150);
      if (lastPeakX >= 0) {
        stroke(255, 110);
        strokeWeight(1.5);
        line(lastPeakX, lastPeakY, x, peakY);
      }
      lastPeakX = x;
      lastPeakY = peakY;
    }
    if (mouseX > x - 5 && mouseX < x + 5 && mouseY > 150 && mouseY < 550) {
      hover = i;
    }
  }

  textSize(16);
  fill(255, 200, 0);
  text("hip hop", 50, 620);
  fill(255, 90, 170);
  text("pop", 140, 620);
  fill(80, 170, 255);
  text("rnb", 200, 620);
  fill(120, 230, 120);
  text("disco/funk", 260, 620);
  fill(200);
  text("rock", 370, 620);
  text("Bar = mood before to mood after. Outline cap = skipped. Wave = mood peaks (7+).", 50, 655);


  noStroke();
  fill(255);
  rect(mouseX, mouseY, 10, 6);
  
// Alllows you to see song details when you hover
  if (hover >= 0) {
    float boxX = mouseX + 12;
    if (boxX + 300 > width) {
      boxX = mouseX - 312;
    }
    fill(255);
    rect(boxX, mouseY, 300, 68);
    fill(0);
    textSize(13);
    text(songs[hover].name + " (" + songs[hover].genre + ")", boxX + 10, mouseY + 20);
    text("Where: " + songs[hover].activity, boxX + 10, mouseY + 38);
    if (songs[hover].moodA < 0) {
      text("Skipped at 0% (" + songs[hover].reason + ")", boxX + 10, mouseY + 56);
    } else if (songs[hover].skip) {
      text("Mood: " + int(songs[hover].moodB) + " -> " + int(songs[hover].moodA) + " (skipped: " + songs[hover].reason + ")", boxX + 10, mouseY + 56);
    } else {
      text("Mood: " + int(songs[hover].moodB) + " -> " + int(songs[hover].moodA), boxX + 10, mouseY + 56);
    }
  }
}
