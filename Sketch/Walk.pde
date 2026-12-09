class Walk {
  final LocalDate date;

  final int
    timeStarted,
    timeEnded,
    avgBpm,
    activeKcal,
    effort,
    duration;

  final boolean withDog;
  final float distance;

  final String title;
  final String[] details;
  PVector position;

  Walk(String date, int timeStarted, int timeEnded, boolean withDog, float distance, int avgBpm, int activeKcal, int effort) {
    this.date = LocalDate.parse(date, Sketch.DATE_FORMATTER);
    this.timeStarted = timeStarted;
    // roll over to next day (add 24 hours in seconds)
    this.timeEnded = timeEnded < timeStarted ? timeEnded + 24 * 3600 : timeEnded;
    this.withDog = withDog;
    this.distance = distance;
    this.avgBpm = avgBpm;
    this.activeKcal = activeKcal;
    this.effort = effort;
    this.duration = this.timeEnded - this.timeStarted;

    title = "%s, %s".formatted(this.date.getDayOfWeek(), this.date.format(Sketch.DATE_FORMATTER));

    var fmt = "%-22s%s";
    details = new String[] {
      fmt.formatted("Time Started", formatTime(this.timeStarted)),
      fmt.formatted("Time Ended", formatTime(this.timeEnded)),
      fmt.formatted("With Dog", withDog ? "Yes" : "No"),
      fmt.formatted("Distance", distance + " km"),
      fmt.formatted("Average Heart Rate", avgBpm + " BPM"),
      fmt.formatted("Active Kilocalories", activeKcal + " kcal"),
      fmt.formatted("Effort", effort + "/10")
    };
  }

  void draw() {
    var isBlinking = withDog && isBlinkOn();
    fillBlinkColour(isBlinking);

    var isSelected = this == Sketch.selectedWalk;

    if (isSelected) {
      stroke(#6f8dde);
    }

    position = new PVector (
      map(
        activeKcal * Sketch.tick,
        0,
        width,
        0,
        distance * 100 + Sketch.offset
      ) / 100 % width,
      (map(
        avgBpm,
        0,
        height,
        0,
        duration * Sketch.tick
      ) / 100 + (paused ? 0 : random(effort * 0.1)) + Sketch.offset) % height
    );

    circle(position.x, position.y, isSelected ? 14 : isBlinking ? 6 : 2);

    noStroke();
  }

  boolean clickedOn(float region) {
    return (
      mouseX >= position.x - region &&
      mouseX <= position.x + region &&
      mouseY >= position.y - region &&
      mouseY <= position.y + region
    );
  }
}
