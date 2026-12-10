/*
 * Copyright (C) 2018 ETH Zurich and University of Bologna
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#include <stdio.h>
#include "pulp.h"
#include <implem/delay.h>

#define MSG_LEN 8

// Replace with the exact UART0 RX and TX event macros from your headers
// (for example, ARCHI_SOC_EVENT_UART_RX / ARCHI_SOC_EVENT_UART_TX or channel IDs)
#ifndef UART0_RX_EVT_ID
#define UART0_RX_EVT_ID 0
#endif

#ifndef UART0_TX_EVT_ID
#define UART0_TX_EVT_ID 1
#endif

typedef enum {
    EVT_NONE = 0,
    EVT_TX_ONLY = 1,
    EVT_RX_ONLY = 2,
    EVT_BOTH = 3
} uart_evt_state_t;

static volatile unsigned int tx_fired_count = 0;
static volatile unsigned int rx_fired_count = 0;
static volatile uart_evt_state_t uart_evt_state = EVT_NONE;

static const unsigned char tx_buf[MSG_LEN] = "ABCDEFGH";
static unsigned char rx_buf[MSG_LEN];

static void update_evt_state(void) {
    if (tx_fired_count > 0 && rx_fired_count > 0) {
        uart_evt_state = EVT_BOTH;
    } else if (tx_fired_count > 0) {
        uart_evt_state = EVT_TX_ONLY;
    } else if (rx_fired_count > 0) {
        uart_evt_state = EVT_RX_ONLY;
    } else {
        uart_evt_state = EVT_NONE;
    }
}

void __attribute__((interrupt)) soc_event_handler(void) {
    unsigned int evt = hal_itc_fifo_pop();

    if (evt == UART0_TX_EVT_ID) {
        tx_fired_count++;
    }
    if (evt == UART0_RX_EVT_ID) {
        rx_fired_count++;
    }

    update_evt_state();

    // Clear the pending SoC event interrupt in the FC ITC
    hal_itc_status_clr(1 << ARCHI_FC_EVT_SOC_EVT);
}

int main(void) {
    int irq_state = hal_irq_disable();

    rt_irq_set_handler(ARCHI_FC_EVT_SOC_EVT, soc_event_handler);
    hal_itc_enable_set(1 << ARCHI_FC_EVT_SOC_EVT);

    hal_irq_restore(irq_state);

    unsigned int uart_base = hal_udma_channel_base(ARCHI_UDMA_UART_ID(0));

    // Arm RX first, then start TX in loopback
    plp_udma_enqueue(
        uart_base + UDMA_CHANNEL_RX_OFFSET,
        (unsigned int)rx_buf,
        MSG_LEN,
        UDMA_CHANNEL_CFG_EN
    );

    plp_udma_enqueue(
        uart_base + UDMA_CHANNEL_TX_OFFSET,
        (unsigned int)tx_buf,
        MSG_LEN,
        UDMA_CHANNEL_CFG_EN
    );

    while (uart_evt_state != EVT_TX_ONLY) {
        hal_itc_wait_for_interrupt();
    }

    printf("\r\n");
    printf("Stats TX: %d\r\n", tx_fired_count);
    printf("Stats RX: %d\r\n", rx_fired_count);

    pos_delay_busy_us(2000);

    return 0;
}

void pe_start(void) {
}