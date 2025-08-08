#!/bin/bash

echo "🧪 Testing MCP Integration for OllamaChat"
echo "========================================"
echo ""

# Test 1: Check if Ollama is running
echo "1️⃣ Testing Ollama connection..."
if curl -s http://localhost:11434/api/tags > /dev/null; then
    echo "✅ Ollama ist online"
else
    echo "❌ Ollama ist nicht erreichbar. Starte Ollama zuerst!"
    exit 1
fi

# Test 2: Check available models
echo ""
echo "2️⃣ Verfügbare Modelle:"
curl -s http://localhost:11434/api/tags | jq -r '.models[].name' 2>/dev/null || echo "Keine Modelle gefunden"

# Test 3: Check MCP configuration
echo ""
echo "3️⃣ Testing MCP Konfiguration..."
if [ -f ".mcp.json" ]; then
    echo "✅ .mcp.json gefunden"
    echo "📋 Konfigurierte MCP Server:"
    cat .mcp.json | jq -r '.mcpServers | keys[]' 2>/dev/null || echo "Fehler beim Lesen der Konfiguration"
else
    echo "❌ .mcp.json nicht gefunden"
fi

# Test 4: Check Claude config
echo ""
echo "4️⃣ Testing Claude Desktop Konfiguration..."
if [ -f "/Users/aaron/.config/claude/claude_desktop_config.json" ]; then
    echo "✅ Claude Desktop Konfiguration gefunden"
else
    echo "❌ Claude Desktop Konfiguration fehlt"
fi

# Test 5: Test MCP servers individually
echo ""
echo "5️⃣ Testing individuelle MCP Server..."

echo "   🔧 Testing filesystem server..."
if timeout 10s npx -y @modelcontextprotocol/server-filesystem --help >/dev/null 2>&1; then
    echo "   ✅ Filesystem server funktioniert"
else
    echo "   ❌ Filesystem server Fehler"
fi

echo "   🔧 Testing brave-search server..."
if timeout 10s npx -y @modelcontextprotocol/server-brave-search --help >/dev/null 2>&1; then
    echo "   ✅ Brave-search server funktioniert"
else
    echo "   ❌ Brave-search server Fehler"
fi

echo "   🔧 Testing fetch server..."
if timeout 10s uvx mcp-server-fetch --help >/dev/null 2>&1; then
    echo "   ✅ Fetch server funktioniert"
else
    echo "   ❌ Fetch server Fehler (uvx möglicherweise nicht installiert)"
fi

echo ""
echo "🎯 Test abgeschlossen. Die App sollte jetzt MCP-Tools verwenden können."
echo "   💡 Starte die App und teste Tool-Aufrufe mit Fragen wie:"
echo "   📁 'Liste die Dateien in meinem Dokumente-Ordner auf'"
echo "   🌐 'Suche im Internet nach aktuellen Swift-Features'"
echo "   📄 'Lade Inhalte von einer Website herunter'"