class Text {
  String label = "";
  final int HIDDEN_FRAMES = 30;
  int size = 12, updatedAt = 0;
  boolean blinks;

  void draw() {
    if (frameCount - updatedAt < HIDDEN_FRAMES) {
      return;
    }

    fillBlinkColour(blinks && isBlinkOn());
    textAlign(CENTER, CENTER);
    textSize(size);
    text(label, width / 2, height / 2);
  }

  void update(String label, int size, boolean blinks) {
    this.label = label;
    this.size = size;
    this.blinks = blinks;

    // `frameCount` is only 0 in `setup()`
    updatedAt = frameCount == 0 ? -HIDDEN_FRAMES : frameCount;
  }
}
