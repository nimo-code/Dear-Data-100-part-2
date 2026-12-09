//this class stores all properties of songs in the CSV
class Song {
  int date;
  int minute;
  String genre;
  String activity;
  float moodB;
  float moodA;
  boolean skip;
  String name;
  String reason;
// sets up each song using Vcode
  Song(int _date, int _minute, String _genre, String _activity, float _moodB, float _moodA, boolean _skip, String _name, String _reason) {
    date = _date;
    minute = _minute;
    genre = _genre;
    activity = _activity;
    moodB = _moodB;
    moodA = _moodA;
    skip = _skip;
    name = _name;
    reason = _reason;
  }

  void display(float x) {
    color c = color(200);
    if (genre.equals("hip hop")) c = color(255, 200, 0);
    if (genre.equals("pop")) c = color(255, 90, 170);
    if (genre.equals("rnb")) c = color(80, 170, 255);
    if (genre.equals("disco/funk")) c = color(120, 230, 120);

    stroke(70);
    strokeWeight(1);
    line(x, 150, x, 550);

    float yB = map(moodB, 0, 10, 550, 150);
    float yA = map(moodA, 0, 10, 550, 150);

    if (moodA < 0) {
      noFill();
      stroke(c);
      strokeWeight(1);
      rect(x - 4, yB - 3, 8, 6); //a hollow rectangle(cap) if the song was skipped at 0%
    } else {
      stroke(c);
      strokeWeight(3);
      line(x, yB, x, yA);
      strokeWeight(1);
      if (skip) {
        noFill();
      } else {
        fill(c);
      }
      rect(x - 4, yA - 3, 8, 6);
    }
  }
}
