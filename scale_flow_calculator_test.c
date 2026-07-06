#include <stdio.h>
#include "scale_flow_calculator.h"

void print_result(uint32_t sample_num, int16_t weight_decig, int16_t flow_decig) {
    printf("Sample: %3u | Weight: %6.1fg | Flow: %6.1fg/s\n",
           sample_num,
           weight_decig / 10.0f,
           flow_decig / 10.0f);
}

int main() {
    ScaleFlowCalculator calc;
    flow_calculator_init(&calc);

    uint32_t sample_num = 0;
    int16_t weight_decig = 0;
    int16_t flow_decig = 0;

    printf("=== Flow Calculator Test (10Hz, 0.1g resolution) ===\n");
    printf("Fixed interval: 100ms per sample\n\n");

    printf("--- Initial state (0g) ---\n");
    for (int i = 0; i < 3; i++) {
        flow_decig = flow_calculator_add_sample(&calc, weight_decig);
        print_result(sample_num++, weight_decig, flow_decig);
    }

    printf("\n--- Pouring starts (5g/s flow) ---\n");
    for (int i = 0; i < 15; i++) {
        weight_decig += 50;
        flow_decig = flow_calculator_add_sample(&calc, weight_decig);
        print_result(sample_num++, weight_decig, flow_decig);
    }

    printf("\n--- Pouring stops ---\n");
    for (int i = 0; i < 5; i++) {
        flow_decig = flow_calculator_add_sample(&calc, weight_decig);
        print_result(sample_num++, weight_decig, flow_decig);
    }

    printf("\n--- Tare ---\n");
    flow_calculator_tare(&calc);
    weight_decig = 0;
    for (int i = 0; i < 10; i++) {
        flow_decig = flow_calculator_add_sample(&calc, weight_decig);
        print_result(sample_num++, weight_decig, flow_decig);
    }

    printf("\n--- Second pour (3g/s flow) ---\n");
    for (int i = 0; i < 10; i++) {
        weight_decig += 30;
        flow_decig = flow_calculator_add_sample(&calc, weight_decig);
        print_result(sample_num++, weight_decig, flow_decig);
    }

    printf("\n=== Test completed ===\n");

    return 0;
}