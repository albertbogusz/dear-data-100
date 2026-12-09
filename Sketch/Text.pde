class Text {
  boolean
    hasSelection,
    blinks;

  String
    label,
    title;

  int size = 12;
  final int DETAILS_SIZE = 12;

  String[] details;

  final color[] DETAILS_COLOURS = {
    #78dbe2, // cyan
    #78aae2, // light blue
    #7c78e2, // purple
    #ad78e2, // violet
    #df78e2, // pink
  };

  void draw() {
    if (!hasSelection) {
      return;
    }

    // hide label near the end of each cycle, just before the next walk is picked (and always show while paused)
    if (paused || tick % Sketch.SWITCH_FRAMES < Sketch.LABEL_FRAMES) {
      fillBlinkColour(blinks && isBlinkOn());
      textAlign(CENTER, CENTER);
      textSize(size);
      text(label, width / 2, height / 2);
    }

    fill(Sketch.FG);
    textAlign(CENTER, TOP);
    textSize(DETAILS_SIZE);
    var lineHeight = textAscent() + textDescent();
    var detailsTop = height - DETAILS_SIZE - details.length * lineHeight;
    text(title, width / 2, detailsTop - 2 * lineHeight); // blank line after title

    // rows are left-aligned as a block centred on the widest row
    var maxWidth = 0f;
    for (var row : details) {
      maxWidth = max(maxWidth, textWidth(row));
    }
    var x = (width - maxWidth) / 2;

    textAlign(LEFT, TOP);
    for (var i = 0; i < details.length; i++) {
      fill(DETAILS_COLOURS[i % DETAILS_COLOURS.length]);
      text(details[i], x, detailsTop + i * lineHeight);
    }
  }

  void update(Walk walk) {
    hasSelection = walk != null;
    if (walk == null) { // using `!hasSelection` here gives `NullPointerException` warning in language server
      return;
    }

    this.label = formatTime(walk.duration);
    this.title = walk.title;
    this.details = walk.details;
    this.size = walk.effort * 10;
    this.blinks = walk.withDog;
  }
}
