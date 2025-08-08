# SVG-Test für OllamaChat

Hier sind verschiedene SVG-Beispiele zum Testen:

## 1. Einfache geometrische Formen

<svg width="300" height="150" xmlns="http://www.w3.org/2000/svg">
    <circle cx="75" cy="75" r="50" fill="#4A90E2" stroke="#2E5C8A" stroke-width="3"/>
    <rect x="150" y="25" width="100" height="100" fill="#F5A623" stroke="#B8860B" stroke-width="2"/>
    <text x="150" y="140" font-family="Arial" font-size="16" fill="#333" text-anchor="middle">
        Geometrische Formen
    </text>
</svg>

## 2. Diagramm mit Gradient

<svg width="350" height="200" xmlns="http://www.w3.org/2000/svg">
    <defs>
        <linearGradient id="blueGradient" x1="0%" y1="0%" x2="0%" y2="100%">
            <stop offset="0%" style="stop-color:#87CEEB;stop-opacity:1" />
            <stop offset="100%" style="stop-color:#4682B4;stop-opacity:1" />
        </linearGradient>
        <linearGradient id="greenGradient" x1="0%" y1="0%" x2="0%" y2="100%">
            <stop offset="0%" style="stop-color:#98FB98;stop-opacity:1" />
            <stop offset="100%" style="stop-color:#228B22;stop-opacity:1" />
        </linearGradient>
    </defs>
    
    <!-- Balkendiagramm -->
    <rect x="50" y="60" width="40" height="120" fill="url(#blueGradient)"/>
    <rect x="110" y="30" width="40" height="150" fill="url(#greenGradient)"/>
    <rect x="170" y="90" width="40" height="90" fill="url(#blueGradient)"/>
    <rect x="230" y="20" width="40" height="160" fill="url(#greenGradient)"/>
    
    <!-- Beschriftungen -->
    <text x="70" y="195" text-anchor="middle" font-size="12" fill="#333">Q1</text>
    <text x="130" y="195" text-anchor="middle" font-size="12" fill="#333">Q2</text>
    <text x="190" y="195" text-anchor="middle" font-size="12" fill="#333">Q3</text>
    <text x="250" y="195" text-anchor="middle" font-size="12" fill="#333">Q4</text>
    
    <text x="175" y="15" text-anchor="middle" font-size="16" font-weight="bold" fill="#333">
        Quartalszahlen 2024
    </text>
</svg>

## 3. Flowchart-ähnliches Diagramm

<svg width="400" height="300" xmlns="http://www.w3.org/2000/svg">
    <!-- Start -->
    <circle cx="200" cy="40" r="30" fill="#E8F5E8" stroke="#4CAF50" stroke-width="2"/>
    <text x="200" y="45" text-anchor="middle" font-size="12" fill="#2E7D32">Start</text>
    
    <!-- Prozess 1 -->
    <rect x="150" y="90" width="100" height="40" rx="5" fill="#E3F2FD" stroke="#2196F3" stroke-width="2"/>
    <text x="200" y="115" text-anchor="middle" font-size="12" fill="#1976D2">Eingabe</text>
    
    <!-- Entscheidung -->
    <polygon points="200,160 230,180 200,200 170,180" fill="#FFF3E0" stroke="#FF9800" stroke-width="2"/>
    <text x="200" y="185" text-anchor="middle" font-size="10" fill="#F57C00">Valid?</text>
    
    <!-- Ja-Pfad -->
    <rect x="280" y="160" width="80" height="30" rx="5" fill="#E8F5E8" stroke="#4CAF50" stroke-width="2"/>
    <text x="320" y="180" text-anchor="middle" font-size="11" fill="#2E7D32">Verarbeiten</text>
    
    <!-- Nein-Pfad -->
    <rect x="50" y="160" width="80" height="30" rx="5" fill="#FFEBEE" stroke="#F44336" stroke-width="2"/>
    <text x="90" y="180" text-anchor="middle" font-size="11" fill="#C62828">Fehler</text>
    
    <!-- Ende -->
    <circle cx="200" cy="240" r="25" fill="#F3E5F5" stroke="#9C27B0" stroke-width="2"/>
    <text x="200" y="245" text-anchor="middle" font-size="11" fill="#7B1FA2">Ende</text>
    
    <!-- Pfeile -->
    <path d="M200 70 L200 90" stroke="#666" stroke-width="2" marker-end="url(#arrowhead)"/>
    <path d="M200 130 L200 160" stroke="#666" stroke-width="2" marker-end="url(#arrowhead)"/>
    <path d="M230 180 L280 175" stroke="#666" stroke-width="2" marker-end="url(#arrowhead)"/>
    <path d="M170 180 L130 175" stroke="#666" stroke-width="2" marker-end="url(#arrowhead)"/>
    <path d="M320 190 L200 230" stroke="#666" stroke-width="2" marker-end="url(#arrowhead)"/>
    <path d="M90 190 L200 230" stroke="#666" stroke-width="2" marker-end="url(#arrowhead)"/>
    
    <!-- Pfeilspitzen -->
    <defs>
        <marker id="arrowhead" markerWidth="10" markerHeight="7" refX="9" refY="3.5" orient="auto">
            <polygon points="0 0, 10 3.5, 0 7" fill="#666"/>
        </marker>
    </defs>
    
    <!-- Labels -->
    <text x="250" y="175" font-size="10" fill="#4CAF50">Ja</text>
    <text x="150" y="175" font-size="10" fill="#F44336">Nein</text>
</svg>

## 4. Logo-ähnliche Grafik

<svg width="200" height="200" xmlns="http://www.w3.org/2000/svg">
    <defs>
        <radialGradient id="logoGradient" cx="50%" cy="50%" r="50%">
            <stop offset="0%" style="stop-color:#FFD700;stop-opacity:1" />
            <stop offset="70%" style="stop-color:#FFA500;stop-opacity:1" />
            <stop offset="100%" style="stop-color:#FF6347;stop-opacity:1" />
        </radialGradient>
    </defs>
    
    <circle cx="100" cy="100" r="80" fill="url(#logoGradient)" stroke="#B8860B" stroke-width="3"/>
    <text x="100" y="85" text-anchor="middle" font-family="Arial" font-size="24" font-weight="bold" fill="white">
        🤖
    </text>
    <text x="100" y="110" text-anchor="middle" font-family="Arial" font-size="14" font-weight="bold" fill="white">
        AI
    </text>
    <text x="100" y="125" text-anchor="middle" font-family="Arial" font-size="12" fill="white">
        Chat
    </text>
</svg>

---

**Test:** Können diese SVG-Grafiken in der OllamaChat-App korrekt dargestellt werden?