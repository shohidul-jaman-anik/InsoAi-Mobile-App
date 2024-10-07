import 'package:flutter/material.dart';
import 'package:inso_ai/utils/text_styles.dart';

import '../theme/theme_controller.dart';

String? currentSessionId;
showActionDialog(
    String title,
    String desc,
    // ignore: non_constant_identifier_names
    String OkBtnText,
    BuildContext context,
    bool isDark,
    bool isMidnight,
    bool isAmerica,
    bool isNeutral,
    bool isOcean,
    isWolverine,
    isSpartan,
    bool shouldShowCancelBtn,
    Function() onOk) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: isSpartan
            ? Colors.black
            : isWolverine
                ? wolverineBlue
                : isAmerica
                    ? americaBlue
                    : isNeutral
                        ? neutralOrange
                        : isOcean
                            ? oceanBg
                            : null,
        title: Text(title,
            style: boldText.copyWith(
                color: isWolverine
                    ? wolverineYellow
                    : isDark || isMidnight || isAmerica || isSpartan
                        ? Colors.white
                        : null)),
        content: Text(desc,
            style: normalText.copyWith(
                color: isWolverine
                    ? wolverineYellow
                    : isDark || isMidnight || isAmerica || isSpartan
                        ? Colors.white
                        : Colors.black)),
        actions: <Widget>[
          if (shouldShowCancelBtn) ...[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel',
                  style: normalText.copyWith(
                      color: isWolverine
                          ? wolverineYellow
                          : isDark || isMidnight || isAmerica || isSpartan
                              ? Colors.white
                              : Colors.black)),
            ),
          ],
          TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onOk();
              },
              child: Text(OkBtnText,
                  style: normalText.copyWith(
                      color: isWolverine
                          ? wolverineYellow
                          : isDark || isMidnight || isAmerica || isSpartan
                              ? Colors.white
                              : Colors.black))),
        ],
      );
    },
  );
}
