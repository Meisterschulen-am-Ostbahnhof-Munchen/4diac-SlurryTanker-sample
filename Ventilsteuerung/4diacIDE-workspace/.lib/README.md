# Bibliotheken

Wir verwenden ausschliesslich Bibliotheken in Version **3.0.0**.

Aeltere Versionen (z.B. 1.0.0) sind nicht zu verwenden, auch wenn sie
in der 4diac-IDE-Typbibliothek vorhanden sind.

## Auf logiBUS nicht unterstützt

- **powerlink-3.0.0**: POWERLINK-Manager (`POWERLINK_MN`) und
  B&R-X20-Klemmen. Das FORTE-Modul braucht den Stack openPOWERLINK
  und direkten Ethernet-Zugriff über pcap, dafür gibt es keinen
  ESP-IDF-Port. Es gibt weder Firmware noch ELF, ein Deploy scheitert
  mit „unknown type“. Die Lib liegt nur bei, weil sie zur 4diac IDE
  gehört.
