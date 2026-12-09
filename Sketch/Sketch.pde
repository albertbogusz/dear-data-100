import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Collections;

static final int
  FRAME_RATE = 120,
  LABEL_FRAMES = FRAME_RATE * 2,
  SWITCH_FRAMES = (FRAME_RATE * 5) / 2; // 2.5 sec

final ArrayList<Walk>
  walks = new ArrayList<Walk>(),
  unpickedWalks = new ArrayList<Walk>();

String dateRangeLabel;
static boolean paused;
static int
  tick,
  offset;

static Walk selectedWalk;
final Text text = new Text();

static final color FG = #ced4f2;
static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy.MM.dd");

void setup() {
  surface.setTitle("Dear Data 100");
  size(804, 804);
  frameRate(FRAME_RATE);
  textFont(createFont("Monospaced", 12));
  init();
}

void draw() {
  background(#0d0d0d);
  noStroke();

  textAlign(CENTER, CENTER);
  textSize(12);
  fill(#ced4f2);

  text(dateRangeLabel, width / 2, height * 0.025);

  if (walks.isEmpty()) {
    return;
  }

  if (!paused) {
    tick++;

    if (tick % SWITCH_FRAMES == 0) {
      randomiseOffset();
    }
  }

  for (var walk : walks) {
    walk.draw();
  }

  if (selectedWalk != null) {
    text.draw();
  }
}

void mousePressed() {
  walks
    .stream()
    .filter(walk -> walk.clickedOn(5))
    .findFirst()
    .ifPresentOrElse(walk -> selectedWalk = walk, () -> selectedWalk = null);

  text.update(selectedWalk);
}

void mouseWheel(MouseEvent e) {
  offset = max(15, offset + e.getCount() * (e.isAltDown() ? 16 : 2));
}

void keyPressed() {
  if (key == ' ') {
    paused = !paused;
  } else if (key == 'r') {
    init();
  } else if (key == 'd' && selectedWalk != null) {
    walks.remove(selectedWalk);
    unpickedWalks.remove(selectedWalk);
    selectedWalk = null;
    updateDateRangeLabel();
    randomiseOffset();
  } else if (key == 's') {
    save("specks.png");
  }
}

void init() {
  tick = 0;
  walks.clear();
  unpickedWalks.clear();

  for (var row : loadTable("walks.csv", "header").rows()) {
    if (!isRowComplete(row)) {
      continue;
    }

    walks.add(new Walk (
      row.getString("Date (YYYY.MM.DD)"),
      parseHrMinSecTime(row.getString("Time Started (HH:MM:SS)")),
      parseHrMinSecTime(row.getString("Time Ended (HH:MM:SS)")),
      row.getString("With Dog (True/False)").equals("True"),
      row.getFloat("Distance (km)"),
      row.getInt("Average Heart Rate (BPM)"),
      row.getInt("Active Kilocalories"),
      row.getInt("Effort (1-10)")
    ));
  }

  updateDateRangeLabel();
  randomiseOffset();
}

void updateDateRangeLabel() {
  if (walks.isEmpty()) {
    dateRangeLabel = "Data unavailable";
    return;
  }

  var dates = walks.stream().map(walk -> walk.date).toList();
  var dogWalks = walks.stream().filter(walk -> walk.withDog).count();
  dateRangeLabel = "Data from %s to %s (%d %s, %d with dog)".formatted(
    Collections.min(dates).format(DATE_FORMATTER),
    Collections.max(dates).format(DATE_FORMATTER),
    walks.size(),
    walks.size() == 1 ? "walk" : "walks",
    dogWalks
  );
}

void randomiseOffset() {
  if (walks.isEmpty()) {
    return;
  }

  if (unpickedWalks.isEmpty()) {
    unpickedWalks.addAll(walks);
  }

  selectedWalk = unpickedWalks.remove((int)random(unpickedWalks.size()));
  offset = (int)random(selectedWalk.duration);
  text.update(selectedWalk);
}

boolean isBlinkOn() {
  return millis() / 200 % 4 == 0;
}

void fillBlinkColour(boolean isBlinkOn) {
  fill(isBlinkOn ? #9db1e8 : #4f76e2);
}

boolean isRowComplete(TableRow row) {
  for (var i = 0; i < row.getColumnCount(); i++) {
    if (row.getString(i).isBlank()) {
      return false;
    }
  }
  return true;
}

int parseHrMinSecTime(String time) {
  var parts = int(time.split(":"));
  return parts[0] * 3600 + parts[1] * 60 + parts[2];
}

String formatTime(int time) {
  return "%02d:%02d:%02d".formatted(time / 3600, (time % 3600) / 60, time % 60);
}
