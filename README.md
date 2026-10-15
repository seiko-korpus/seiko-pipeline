

Diese Pipeline kann genutzt werden, um die SeiKo-EXMARaLDA-Dateien mit eigenen Annotationen wieder ANNIS-kompatibel zu machen. Wenn eigene Annotationsspuren hinzugefügt wurden, muss die Datei exb2annis.toml angepasst werden, damit diese Spuren auch in ANNIS angezeigt werden. Wird exb2annis.toml nicht angepasst, kann trotzdem ein neues Korpus mit den neuen Annotationen gebaut und dieses auch in ANNIS eingepflegt werden. Die Trefferanzahl und die Dateien, die diese enthalten, werden ebenfalls angezeigt, allerdings wird die neue Spur selbst nicht angezeigt. Über ANNIMATE können die Treffer ebenfalls abgefragt werden und es kann eine reguläre, vollständige Abfrage heruntergeladen werden.

Für die vollständige Funktionsfähigkeit in ANNIS, also das Anzeigen der neuen Spuren, kann die Pipeline so angepasst werden: Bei der Aufführung optionaler Annotationsspuren (Z. 197-224) muss die neue erstellte Spur hinzugefügt werden. Diese muss den gleichen Sprecher wie die anderen Annotationsspuren (PART_CLEAN) haben und kann dann nach dem gleichen Schema hinzugefügt werden, also: "clean::neuespur" = \[ "tag1", "tag2", "tag3" \]

Außerdem muss die neue Spur der Auflistung in Z. 195 hinzugefügt werden, ebenfalls nach dem gleichen Schema wie die anderen Spuren, also: /clean::neuespur/

