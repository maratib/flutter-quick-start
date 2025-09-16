# Flutter Glass Effect

Flutter Glass Effect sample.

### Full source code

[Github](https://github.com/maratib/flutter-clip-path)

<table width="100%">
<tr><td valign="top">

```dart
import 'dart:ui';

import 'package:flutter/material.dart';

class GlassEffect extends StatelessWidget {
  const GlassEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            // color: Colors.white.withOpacity(0.3),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white70, Colors.white10],
            ),
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Center(child: Text('Glass')),
        ),
      ),
    );
  }
}
```

</td><td valign="top">

![Flutter GlassEffect](glass-effect.jpg)

</td></tr>
</table>
