# Markdown Rendering Test

## Übersicht
Dieses Dokument testet die neuen **erweiterten Markdown-Rendering-Funktionen** in der OllamaChat-App.

## Features

### 1. Text-Formatierung
- **Fett** und *kursiv* Text
- `Inline Code` mit Hintergrund
- ~~Durchgestrichen~~

### 2. Code-Blöcke mit Syntax-Highlighting

```python
def fibonacci(n):
    """Berechnet die n-te Fibonacci-Zahl."""
    if n <= 1:
        return n
    return fibonacci(n-1) + fibonacci(n-2)

# Beispiel-Verwendung
for i in range(10):
    print(f"F({i}) = {fibonacci(i)}")
```

```javascript
// Modern JavaScript mit Async/Await
async function fetchData(url) {
    try {
        const response = await fetch(url);
        const data = await response.json();
        return data;
    } catch (error) {
        console.error('Fehler beim Laden:', error);
    }
}
```

### 3. Tabellen
| Feature | Status | Beschreibung |
|---------|---------|-------------|
| **Streaming Markdown** | ✅ Implementiert | Performante Markdown-Parsing |
| **DOMPurify** | ✅ Implementiert | Sicherheit gegen XSS |
| **Syntax Highlighting** | ✅ Implementiert | Code-Blöcke mit Farben |
| **Rich Tables** | ✅ Implementiert | Schöne Tabellen-Darstellung |
| **Image Support** | ⚠️ In Entwicklung | Bilder und Grafiken |

### 4. Listen

#### Ungeordnete Liste:
- Erstes Element
- Zweites Element mit **fetter** Hervorhebung
- Drittes Element mit `Code`
  - Verschachtelte Liste
  - Mit mehreren Ebenen
    - Noch tiefer verschachtelt

#### Geordnete Liste:
1. Schritt 1: App starten
2. Schritt 2: Model auswählen
3. Schritt 3: Markdown testen
4. Schritt 4: Ergebnisse bewerten

### 5. Zitate

> "Die beste Art, die Zukunft vorherzusagen, ist, sie zu erschaffen."
> — Alan Kay

> Mehrzeiliges Zitat mit **formatiertem** Text und `Code`.
> Dies demonstriert die Darstellung längerer Zitate.

### 6. Trennlinien

---

### 7. Links und Bilder

- [GitHub Repository](https://github.com/example/repo)
- ![Logo](https://via.placeholder.com/150/0000FF/FFFFFF?text=Logo)

## Sicherheitstests

Versuche bösartiger Code (wird durch DOMPurify gefiltert):
- `<script>alert('XSS')</script>`
- `<img src="x" onerror="alert('XSS')">`

## Fazit

Die neue **sichere und performante** Markdown-Implementierung bietet:

1. ✅ **Sicherheit** durch DOMPurify-Sanitisierung  
2. ✅ **Performance** durch DOM-optimierte Updates
3. ✅ **Rich Content** mit Tabellen, Code und Bildern
4. ✅ **Zukunftssicher** für Streaming-Implementierung

---

*Test abgeschlossen am $(date)*