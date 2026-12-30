# sticky_headers_ce

[![pub package](https://img.shields.io/pub/v/sticky_headers_ce.svg)](https://pub.dev/packages/sticky_headers_ce)

A maintained fork of [sticky_headers](https://pub.dev/packages/sticky_headers) by Simon Lightfoot (Flutter Community). The last sticky_headers release is from May 2022. Same API.

**Switching from sticky_headers:** change the dependency to `sticky_headers_ce: ^0.5.1` and imports to `package:sticky_headers_ce/sticky_headers.dart`. Nothing else changes.

**What's fixed in this fork**
- Headers no longer jump or end up in the wrong place after `jumpTo`, `animateTo` or a big fling (the position is now worked out when painting, after the list has placed its items)
- No 1-pixel gap above a stuck header at fractional scroll offsets
- A header taller than its content is laid out correctly with `overlapHeaders: true`
- An empty header no longer reports `NaN` to `StickyHeaderBuilder` / `callback`
- No `window` singleton (works with multiple views and current Flutter); Dart 3
- `header` is optional: leave it out for items that belong under the previous header (#8)

Lets you place headers on scrollable content that will stick to the top of the container
whilst the content is scrolled.

<img src="https://raw.githubusercontent.com/Munawer-Ali/sticky_headers_ce/master/screenshots/sticky_headers.png" width="360" alt="StickyHeader keeping the day header on top while scrolling" />

## Usage
You can place a `StickyHeader` or `StickyHeaderBuilder`
inside any scrollable content, such as:  `ListView`, `GridView`, `CustomScrollView`,
`SingleChildScrollView` or similar.

Depend on it:
```yaml
dependencies:
  sticky_headers_ce: ^0.5.1
```

Import it:
```dart
import 'package:sticky_headers_ce/sticky_headers.dart';
```

Use it:
```dart
class Example extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemBuilder: (context, index) {
      return StickyHeader(
        header: Container(
          height: 50.0,
          color: Colors.blueGrey[700],
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          alignment: Alignment.centerLeft,
          child: Text('Header #$index',
            style: const TextStyle(color: Colors.white),
          ),
        ),
        content: Container(
          child: Image.network(
            imageForIndex(index), 
            fit: BoxFit.cover,
            width: double.infinity, 
            height: 200.0,
          ),
        ),
      );
    });
  }
}
```


## Examples

### Example 1 - Headers and Content
![Demo 1](https://github.com/slightfoot/flutter_sticky_headers/raw/gh-pages/demo1.gif)

### Example 2 - Animated Headers with Content
![Demo 2](https://github.com/slightfoot/flutter_sticky_headers/raw/gh-pages/demo2.gif)

### Example 3 - Headers overlapping the Content
![Demo 3](https://github.com/slightfoot/flutter_sticky_headers/raw/gh-pages/demo3.gif)

## Bugs/Requests
If you encounter any problems feel free to open an issue. If you feel the library is
missing a feature, please raise a ticket on Github and I'll look into it.
Pull request are also welcome.


## FAQ

**Is sticky_headers still maintained?**
The last sticky_headers release was 0.3.0+2 in May 2022 and open pull requests were never merged. `sticky_headers_ce` merges the fixes and keeps the same API.

**My sticky header jumps or isn't at the top after scrolling to an offset. Why?**
`sticky_headers` read its position during layout, before the list had moved the item, so after a jump the header could sit in the wrong spot. `sticky_headers_ce` places the header during paint, when the position is final.

**Does it work with GridView or CustomScrollView?**
Yes, anywhere a normal `ListView` item works: put the `StickyHeader` inside the scrollable.

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/sticky_headers_ce/issues).
