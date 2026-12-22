import 'package:flutter/widgets.dart';

/// Animation length that honours the "remove animations" system setting.
Duration motionDuration(BuildContext context, [int ms = 250]) =>
    MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : Duration(milliseconds: ms);


