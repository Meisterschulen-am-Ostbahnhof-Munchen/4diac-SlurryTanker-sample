# Bibliotheken

Wir verwenden ausschliesslich Bibliotheken in Version **3.0.0**.

Aeltere Versionen (z.B. 1.0.0) sind nicht zu verwenden, auch wenn sie
in der 4diac-IDE-Typbibliothek vorhanden sind.

## powerlink-3.0.0 auf logiBUS (in Erprobung)

- **powerlink-3.0.0**: POWERLINK-Manager (`POWERLINK_MN`) und
  B&R-X20-Klemmen. Der Stack openPOWERLINK steckt in der Firmware,
  die ELF enthält nur die Bausteine und das Einlesen von `xap.xml`.
- Nur auf dem **Trainer20** (ESP32-S31) mit der Firmware-Option
  `CONFIG_LOGIBUS_POWERLINK`. Auf allen anderen Boards hat die
  Firmware nur Platzhalter, `POWERLINK_MN` meldet dann in STATUS
  „POWERLINK is not available on this device“.
- `mnobd.cdc` und `xap.xml` liegen auf dem Gerät in `/data`; in
  `POWERLINK_MN` den vollen Pfad angeben, z. B. `/data/xap.xml`.
- Der Hardwaretest über eine Übung steht noch aus.
