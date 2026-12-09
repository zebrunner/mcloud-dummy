# Zebrunner MCloud dummy devices

- Not an emulator: it speaks the protocols the farm uses to reach a device (adb, WebDriverAgent and its MJPEG stream) and answers them as a phone does.
- The real farm runs unchanged on top of it: [mcloud-agent](https://github.com/zebrunner/mcloud-agent), the connectors, STF, Appium and the hub.
- Every device shows a small fake app on its synthetic screen; a tap of STF, a click of Appium or `adb shell input` lands on the same app.
- One static Go program, about 10 MB idle for 200 devices; a dashboard and a control API of the faults.

The image is a part of [Zebrunner MCloud](https://github.com/zebrunner/mcloud), the device farm of [Zebrunner](https://zebrunner.com/): a test tool: the devices of a test farm without phones.

The source code, the documentation and the issues: [zebrunner/mcloud-dummy](https://github.com/zebrunner/mcloud-dummy). The license: [Apache License 2.0](https://github.com/zebrunner/mcloud-dummy/blob/develop/LICENSE).
