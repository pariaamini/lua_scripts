
// works for 1k motor freq, brushedwithrelay mode

const int PWM_PIN = A0; // connect pin A0 to PWM Signal output (ground it too)
const int THRESHOLD = 340;

void setup() {
    Serial.begin(115200);
    pinMode(PWM_PIN, INPUT);
}

void loop() {

    unsigned long highCount = 0;
    unsigned long totalCount = 0;
    unsigned long risingEdges = 0;

    bool previousState = analogRead(PWM_PIN) > THRESHOLD;

    unsigned long startTime = micros();

    while (micros() - startTime < 500000UL) {

        int reading = analogRead(PWM_PIN);
        bool currentState = reading > THRESHOLD;

        if (currentState) {
            highCount++;
        }

        if (currentState && !previousState) {
            risingEdges++;
        }

        previousState = currentState;
        totalCount++;
    }

    unsigned long elapsed = micros() - startTime;

    float duty = 100.0 * highCount / totalCount;
    float frequency = risingEdges * 1000000.0 / elapsed;
	
    Serial.print("Frequency: ");
    Serial.print(frequency);
    Serial.print(" Hz | Duty: ");
    Serial.print(duty);
    Serial.print("% | Samples: ");
    Serial.println(totalCount);

    delay(250);
}
