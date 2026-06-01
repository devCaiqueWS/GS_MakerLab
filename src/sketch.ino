#include <Servo.h>

Servo servoBraco;
Servo servoGarra;

const int PIN_SERVO_BRACO = 9;
const int PIN_SERVO_GARRA = 10;
const int PIN_LED_STATUS = 13;

int anguloBraco = 90;
int anguloGarra = 90;

void setup() {
  Serial.begin(9600);

  servoBraco.attach(PIN_SERVO_BRACO);
  servoGarra.attach(PIN_SERVO_GARRA);

  pinMode(PIN_LED_STATUS, OUTPUT);

  servoBraco.write(anguloBraco);
  servoGarra.write(anguloGarra);

  digitalWrite(PIN_LED_STATUS, HIGH);

  Serial.println("=== Braço Robótico PBML ===");
  Serial.println("Comandos:");
  Serial.println("U = Up / subir braço");
  Serial.println("D = Down / descer braço");
  Serial.println("O = Open / abrir garra");
  Serial.println("C = Close / fechar garra");
}

void loop() {
  if (Serial.available() > 0) {
    char comando = Serial.read();

    comando = toupper(comando);

    switch (comando) {
      case 'U':
        anguloBraco = 45;
        servoBraco.write(anguloBraco);
        piscarLED();
        Serial.println("Braço subindo - 45 graus");
        break;

      case 'D':
        anguloBraco = 135;
        servoBraco.write(anguloBraco);
        piscarLED();
        Serial.println("Braço descendo - 135 graus");
        break;

      case 'O':
        anguloGarra = 30;
        servoGarra.write(anguloGarra);
        piscarLED();
        Serial.println("Garra aberta - 30 graus");
        break;

      case 'C':
        anguloGarra = 110;
        servoGarra.write(anguloGarra);
        piscarLED();
        Serial.println("Garra fechada - 110 graus");
        break;

      default:
        Serial.println("Comando inválido. Use U, D, O ou C.");
        break;
    }
  }
}

void piscarLED() {
  digitalWrite(PIN_LED_STATUS, LOW);
  delay(150);
  digitalWrite(PIN_LED_STATUS, HIGH);
}