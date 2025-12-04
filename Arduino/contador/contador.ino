#include <WiFi.h>
#include <WebServer.h>
#include <time.h>
#include <sys/time.h>

// 🔹 Configuração do Access Point
const char* ssid = "SCRM-04";
const char* password = "12345678";

WebServer server(80);

const int trigPin = 14;   // TRIG do sensor ultrassônico
const int echoPin = 27;   // ECHO do sensor ultrassônico (use divisor de tensão!)
const int ledAzul  = 2;   // LED azul interno do ESP32 (GPIO2)
const int ledVerm  = 12;  // LED vermelho externo no GPIO12

#define MAX_REGISTROS 500

struct Registro {
  float distancia;
  String dataHora;
};

Registro registros[MAX_REGISTROS];
int registroIndex = 0;
int totalRegistros = 0;

float ultimaDist = 0;
bool movimentoDetectado = false;
unsigned long lastBlink = 0;

// -------------------- Função de medição --------------------
float measureDistance() {
  long duration;
  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);
  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigPin, LOW);

  duration = pulseIn(echoPin, HIGH, 30000);
  if (duration == 0) return 9999;
  return (duration * 0.0343) / 2;
}

// -------------------- Ajuste de horário --------------------
void setLocalTimeFromBuild() {
  struct tm tm_build = {0};
  strptime(__DATE__ " " __TIME__, "%b %d %Y %H:%M:%S", &tm_build);
  time_t t = mktime(&tm_build);
  struct timeval now = { .tv_sec = t };
  settimeofday(&now, NULL);
}

// -------------------- Página HTML principal --------------------
void handleRoot() {
  int acessosUltimaHora = 0;
  int acessosUltimos20 = 0;
  int acessosUltimos5 = 0;

  time_t agora = time(NULL);

  for (int i = 0; i < totalRegistros; i++) {
    int idx = (registroIndex - 1 - i + MAX_REGISTROS) % MAX_REGISTROS;
    struct tm t = {0};
    strptime(registros[idx].dataHora.c_str(), "%d/%m/%Y %H:%M:%S", &t);
    time_t tempoRegistro = mktime(&t);
    double diferenca = difftime(agora, tempoRegistro) / 60.0;

    if (diferenca <= 60) acessosUltimaHora++;
    if (diferenca <= 20) acessosUltimos20++;
    if (diferenca <= 5)  acessosUltimos5++;
  }

  String html = "<!DOCTYPE html><html><head><meta charset='UTF-8'>";
  html += "<meta http-equiv='refresh' content='1'>";
  html += "<title>Sensor Contador de Acessos</title>";
  html += "<style>";
  html += "body { font-family: Arial, sans-serif; background-color: #f4f6f8; text-align: center; }";
  html += "h2 { color: #003366; font-size: 28px; margin-top: 20px; }";
  html += "h3 { color: #333; font-size: 18px; margin: 5px 0; }";
  html += ".resumo { display: inline-block; background: #fff; border-radius: 15px; padding: 20px 40px; margin-top: 25px; box-shadow: 2px 2px 10px rgba(0,0,0,0.1); }";
  html += ".linha { padding: 10px 20px; border-radius: 8px; margin: 10px 0; font-size: 18px; font-weight: bold; color: #fff; }";
  html += ".hora { background-color: #0077cc; }";
  html += ".vinte { background-color: #00b386; }";
  html += ".cinco { background-color: #e67e22; }";
  html += "a { display: inline-block; margin-top: 25px; font-size: 18px; text-decoration: none; color: #0066cc; }";
  html += "a:hover { text-decoration: underline; }";
  html += "</style></head><body>";

  html += "<h2>Sensor Contador de Acessos<br> Em Teste</h2>";
  html += "<h3>Responsáveis: Larissa e Deborah - 3DSTB 12</h3>";
  html += "<h3>Orientador: Prof. Israel</h3>";

  html += "<div class='resumo'>";
  html += "<div class='linha hora'>Última Hora: " + String(acessosUltimaHora) + " acessos</div>";
  html += "<div class='linha vinte'>Últimos 20 minutos: " + String(acessosUltimos20) + " acessos</div>";
  html += "<div class='linha cinco'>Últimos 5 minutos: " + String(acessosUltimos5) + " acessos</div>";
  html += "</div>";

  html += "<br><a href='/download'>📥 Baixar CSV com registros</a>";

  html += "</body></html>";
  server.send(200, "text/html", html);
}

// -------------------- Função de download do CSV --------------------
void handleDownload() {
  String csv = "Data/Hora,Distancia(cm)\n";
  if (totalRegistros > 0) {
    int start = (registroIndex - totalRegistros + MAX_REGISTROS) % MAX_REGISTROS;
    for (int i = 0; i < totalRegistros; i++) {
      int idx = (start + i) % MAX_REGISTROS;
      csv += registros[idx].dataHora + "," + String(registros[idx].distancia, 2) + "\n";
    }
  }
  server.sendHeader("Content-Type", "text/csv");
  server.sendHeader("Content-Disposition", "attachment; filename=\"medicoes.csv\"");
  server.send(200, "text/csv", csv);
}

// -------------------- Setup --------------------
void setup() {
  Serial.begin(115200);
  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);
  pinMode(ledAzul, OUTPUT);
  pinMode(ledVerm, OUTPUT);

  for (int i = 0; i < MAX_REGISTROS; i++) {
    registros[i].distancia = 0;
    registros[i].dataHora = "";
  }
  registroIndex = 0;
  totalRegistros = 0;
  ultimaDist = 0;
  movimentoDetectado = false;

  Serial.println("🗑️ Registros zerados ao iniciar.");

  Serial.println("🔄 Iniciando Access Point...");
  WiFi.softAP(ssid, password);
  Serial.print("✅ SSID: "); Serial.println(ssid);
  Serial.print("📡 IP do ESP32 (AP): "); Serial.println(WiFi.softAPIP());

  setLocalTimeFromBuild();

  server.on("/", handleRoot);
  server.on("/download", handleDownload);
  server.begin();
  Serial.println("🌐 Servidor web iniciado.");
}

// -------------------- Loop principal --------------------
void loop() {
  float dist = measureDistance();

  if (dist > 5 && dist < 115.0) {  
    if (abs(dist - ultimaDist) > 5) {
      if (!movimentoDetectado) {
        movimentoDetectado = true;

        String dataHora = "N/A";
        time_t now = time(NULL);
        struct tm *timeinfo = localtime(&now);
        if (timeinfo) {
          char timeStringBuff[64];
          strftime(timeStringBuff, sizeof(timeStringBuff), "%d/%m/%Y %H:%M:%S", timeinfo);
          dataHora = String(timeStringBuff);
        }

        registros[registroIndex].distancia = dist;
        registros[registroIndex].dataHora = dataHora;
        registroIndex = (registroIndex + 1) % MAX_REGISTROS;
        if (totalRegistros < MAX_REGISTROS) totalRegistros++;

        Serial.println("🚶 Movimento detectado: " + String(dist, 2) + " cm em " + dataHora);

        digitalWrite(ledVerm, HIGH);
        delay(200);
        digitalWrite(ledVerm, LOW);
      }
    }
  } else {
    movimentoDetectado = false;
  }

  ultimaDist = dist;

  if (millis() - lastBlink >= 2000) {
    lastBlink = millis();
    digitalWrite(ledAzul, HIGH);
    delay(100);
    digitalWrite(ledAzul, LOW);
  }

  server.handleClient();
  delay(100);
}