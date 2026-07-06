#include "scale_flow_calculator.h"

void flow_calculator_init(ScaleFlowCalculator* calc) {
    calc->sample_count = 0;
    calc->sample_head = 0;
    calc->flow_count = 0;
    calc->flow_head = 0;
    calc->is_settling = false;
    calc->settle_remaining = 0;
}

int16_t flow_calculator_add_sample(ScaleFlowCalculator* calc, int16_t weight_decig) {
    if (calc->sample_count >= FLOW_WINDOW_SAMPLES) {
        calc->sample_head = (calc->sample_head + 1) % FLOW_WINDOW_SAMPLES;
    } else {
        calc->sample_count++;
    }

    uint8_t tail = (calc->sample_head + calc->sample_count - 1) % FLOW_WINDOW_SAMPLES;
    calc->samples[tail].weight_decig = weight_decig;

    if (calc->sample_count < 2) {
        return 0;
    }

    FlowSample* first = &calc->samples[calc->sample_head];
    FlowSample* last = &calc->samples[tail];

    int16_t delta_weight_decig = last->weight_decig - first->weight_decig;

    if ((delta_weight_decig >= 0 ? delta_weight_decig : -delta_weight_decig) < FLOW_DEADBAND) {
        return 0;
    }

    uint8_t num_intervals = calc->sample_count - 1;
    int32_t flow_raw = ((int32_t)delta_weight_decig * 10) / num_intervals;

    if (flow_raw > FLOW_MAX) {
        flow_raw = FLOW_MAX;
    } else if (flow_raw < -FLOW_MAX) {
        flow_raw = -FLOW_MAX;
    }

    if (calc->flow_count >= FLOW_SMOOTHING_SAMPLES) {
        calc->flow_head = (calc->flow_head + 1) % FLOW_SMOOTHING_SAMPLES;
    } else {
        calc->flow_count++;
    }

    uint8_t flow_tail = (calc->flow_head + calc->flow_count - 1) % FLOW_SMOOTHING_SAMPLES;
    calc->flow_buffer[flow_tail] = (int16_t)flow_raw;

    if (calc->is_settling) {
        calc->settle_remaining--;
        if (calc->settle_remaining == 0) {
            calc->is_settling = false;
        } else {
            return 0;
        }
    }

    int32_t sum = 0;
    for (uint8_t i = 0; i < calc->flow_count; i++) {
        uint8_t idx = (calc->flow_head + i) % FLOW_SMOOTHING_SAMPLES;
        sum += calc->flow_buffer[idx];
    }

    return (int16_t)(sum / calc->flow_count);
}

void flow_calculator_tare(ScaleFlowCalculator* calc) {
    calc->sample_count = 0;
    calc->sample_head = 0;
    calc->flow_count = 0;
    calc->flow_head = 0;
    calc->is_settling = true;
    calc->settle_remaining = FLOW_TARE_SETTLE_SAMPLES;
}

void flow_calculator_reset(ScaleFlowCalculator* calc) {
    flow_calculator_init(calc);
}