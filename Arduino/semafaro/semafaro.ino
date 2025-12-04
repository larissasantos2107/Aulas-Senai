const int ledPin1 = 5;
const int ledPin2 = 18;
const int ledPin3 = 19;
const int buzzer = 21;



void setup() {
  // put your setup code here, to run once:
  pinMode(ledPin1, OUTPUT);
  pinMode(ledPin2, OUTPUT);
  pinMode(ledPin3, OUTPUT);
  pinMode(buzzer, OUTPUT);
}

void loop() {
  // put your main code here, to run repeatedly:
  // this speeds up the simulation

  digitalWrite(ledPin1, HIGH);
  delay(2000);
  digitalWrite(ledPin1, LOW);
  

  digitalWrite(ledPin2, HIGH);
  delay(2000);
  digitalWrite(ledPin2, LOW);
 

  digitalWrite(ledPin3, HIGH);
  digitalWrite(buzzer, HIGH);
  delay(250);
  digitalWrite(buzzer, LOW);
  delay(250);
  digitalWrite(buzzer, HIGH);
  delay(250);
  digitalWrite(buzzer, LOW);
  delay(250);
  digitalWrite(buzzer, HIGH);
  delay(250);
  digitalWrite(buzzer, LOW);
  delay(250);
  digitalWrite(buzzer, HIGH);
  delay(250);
  digitalWrite(buzzer, LOW);
  delay(250);
  digitalWrite(buzzer, HIGH);
  delay(250);
  digitalWrite(buzzer, LOW);
  digitalWrite(ledPin3, LOW);
  digitalWrite(buzzer, LOW);
  
  

}
