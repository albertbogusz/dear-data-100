# Dear Data 100

An assignment for `#CreativeCoding`, part of the [IN1007 Programming in Java](https://curriculum.citystgeorges.ac.uk/subject/2026/IN1007) module @ [City St George's, University of London](https://www.citystgeorges.ac.uk). It is inspired by the [Dear Data](https://www.dear-data.com/theproject) project, using [Processing](https://processing.org) to explore creative coding and data visualisation.

![Screenshot](Sketch/specks.png)

My topic is observations from various walks that I do, each one logged with the following data points:

- Date (YYYY.MM.DD)
- Time Started (HH:MM:SS)
- Time Ended (HH:MM:SS)
- With Dog (True/False)
- Distance (km)
- Average Heart Rate (BPM)
- Active Kilocalories
- Effort (1-10)

My sketch depicts each walk as a drifting speck of "dust" (or snowflakes if you're feeling festive). Each speck's movement is (roughly) determined by the data, with some randomness added. Walks I took with my dog blink and are brighter. Every 2.5 seconds, a new walk is picked at random and selected. Its duration appears in the middle of the screen, sized by how much effort the walk took, and its full details appear at the bottom of the sketch.

Every walk is guaranteed to be shown before any repeats, as once a walk is picked it's set aside from the random pool until all the others have had a turn. This means you can let the sketch run on its own, but you can also interact with it:

- Scroll the mouse wheel to shift the pattern (hold ALT to shift it faster).
- Click a speck to select a different walk and see its details (click background to deselect).
- SPACE pauses and resumes the non-scrolling movement.
- R restarts the sketch with any data changes reloaded.
- D removes the selected walk (if any) from the display and picks a new one.
- S saves a screenshot to the sketch folder (`specks.png`).

## Structure

- [`Sketch/`](Sketch/) : The Processing sketch folder
  - [`Sketch.pde`](Sketch/Sketch.pde) : The sketch's entry point
  - [`data/`](Sketch/data/) : The data

## Running

Open Processing ([download here](https://processing.org/download)) and add the [`Sketch/`](Sketch/) folder (rename if needed) to your sketchbook. Then open the sketch and run it.

Or using the CLI:

```sh
processing cli --sketch=path/to/sketch/folder --run
```

[Zed](https://zed.dev) users can also use the provided [task](.zed/tasks.json).

> [!NOTE]
> Using `processing` requires it to be added to your PATH (also needed for the Zed task). This is typically done automatically during Linux and Windows installations; however, on macOS, you will need to either select `Tools` > `Install "processing"` in Processing and install for all users, or add it to your PATH manually.
>
> You can also run the executable directly by replacing `processing` with the path to the executable (inside the `.app` bundle, e.g. `/Applications/Processing.app/Contents/MacOS/Processing`), and/or change the [`command`](.zed/tasks.json#L4) value in the Zed task.

## License

Released under the [MIT License](LICENSE).
