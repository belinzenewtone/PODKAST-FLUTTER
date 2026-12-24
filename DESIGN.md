# Design

<!-- impeccable:design-schema 1 -->

## World

Quiet editorial listening app. Warm paper in light, charcoal in dark. The episode and the show lead; chrome stays hairline and small. The approved mockup in `mockup/` is the spatial contract for production Flutter.

## Color

Light: background `#F5F2EC`, surface `#FFFFFF`, recessed `#ECE8E0`, line `#E1DCD2`, text `#1A1815` / `#6B665D`, accent `#D9481F` on `#F7E1D8`.

Dark: background `#12110F`, surface `#1B1A17`, recessed `#25231F`, line `#2E2C27`, text `#F1EDE5` / `#A29C90`, accent `#F0693E` on `#3A241B`.

Accent is reserved for primary actions, selected filters, playback, and live state.

The app mark is a charcoal tile with a vermilion play source and two listening arcs, one paper and one vermilion.

## Type

Display titles use Georgia. Body and controls use the platform sans. Kickers and section labels are small, tracked, and uppercase. Durations and percents use tabular figures.

## Space

8pt rhythm. Mobile gutter 20, desktop gutter 32. Breakpoint 840px: phone tab bar and stacked player; desktop sidebar, persistent player bar, optional Now Playing panel.

Control sizes stay on one scale: 40dp icon and circle buttons, 36dp chips, 40dp primary controls, 44dp search, 52dp list artwork. Phone rows ellipsize instead of overflowing, and list artwork falls back to the show cover when an episode image is missing.

Radii: cards 18, hero cards 22, inputs 14, pills fully rounded.

## Surfaces

Cards are hairline, flat, and unshadowed. Search fields sit in the recessed surface. Primary buttons are stadium-shaped vermilion. Secondary actions are outline pills or text links in accent.

## Navigation

Mobile: Home, Discover, Radio, Library, Queue. History and Settings open from Home. Desktop sidebar adds Downloads, History, and Settings.

## Motion

Now Playing opens and retracts on a compositor slide. The mini player crossfades between docked bar and compact pill. The desktop Now Playing panel expands from the right. Description More/Less eases the clipped height. Open and close both start moving immediately on the same ease-out family; exits run slightly faster than entrances. Reduce motion in Settings cuts spatial movement and keeps the state change.

## Copy

The product speaks as a local listener: “Listen”, “Start your library”, “Sign-in is optional”. Account language never implies that listening requires an account.
