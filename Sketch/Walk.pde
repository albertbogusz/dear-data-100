import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

class Walk {
  LocalDate date;
  String dayOfWeek;
  boolean withDog;
  int timeStarted, timeEnded, avgBpm, activeKcal, effort, duration;
  double distance;

  Walk(String date, int timeStarted, int timeEnded, boolean withDog, double distance, int avgBpm, int activeKcal, int effort) {
    this.date = LocalDate.parse(date, DateTimeFormatter.ofPattern("yyyy.MM.dd"));
    this.dayOfWeek = this.date.getDayOfWeek().toString();
    this.timeStarted = timeStarted;
    this.timeEnded = timeEnded;
    this.withDog = withDog;
    this.distance = distance;
    this.avgBpm = avgBpm;
    this.activeKcal = activeKcal;
    this.effort = effort;

    // roll over to next day
    if (this.timeEnded < this.timeStarted) {
      this.timeEnded += 24 * 3600; // add 24 hours in seconds
    }
    this.duration = this.timeEnded - this.timeStarted;
  }

  void draw() {
    var isBlinking = withDog && isBlinkOn();
    fillBlinkColour(isBlinking);
    circle(
      map((float)activeKcal * frameCount, 0, width, 0, (float)distance * 100 + Sketch.offset) / 100 % width,
      (map((float)avgBpm, 0, height, 0, (float)duration * frameCount) / 100 + random(effort * 0.1) + Sketch.offset) % height,
      isBlinking ? 6 : 2
      );
  }
}
