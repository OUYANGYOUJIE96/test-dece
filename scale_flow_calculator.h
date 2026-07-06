#ifndef SCALE_FLOW_CALCULATOR_H
#define SCALE_FLOW_CALCULATOR_H

#include <stdint.h>
#include <stdbool.h>

#define FLOW_WINDOW_SAMPLES 8
#define FLOW_SMOOTHING_SAMPLES 10
#define FLOW_TARE_SETTLE_SAMPLES 6
#define FLOW_DEADBAND 1
#define FLOW_MAX 80

typedef struct {
    int16_t weight_decig;
} FlowSample;

typedef struct {
    FlowSample samples[FLOW_WINDOW_SAMPLES];
    uint8_t sample_count;
    uint8_t sample_head;
    int16_t flow_buffer[FLOW_SMOOTHING_SAMPLES];
    uint8_t flow_count;
    uint8_t flow_head;
    bool is_settling;
    uint8_t settle_remaining;
} ScaleFlowCalculator;

void flow_calculator_init(ScaleFlowCalculator* calc);
int16_t flow_calculator_add_sample(ScaleFlowCalculator* calc, int16_t weight_decig);
void flow_calculator_tare(ScaleFlowCalculator* calc);
void flow_calculator_reset(ScaleFlowCalculator* calc);

#endif