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

#include <pulp.h>
#include <stdio.h>
#include <implem/delay.h>

#define GCD_DONE_EVT_ID 34

uint32_t reg_val;
static volatile unsigned int itrpt_triggered = 0;

void __attribute__((interrupt)) soc_event_handler(void) {
    // Read event ID
    unsigned int evt = hal_itc_fifo_pop();

    // Check event ID
    if (evt == GCD_DONE_EVT_ID) {
        itrpt_triggered = 1;
    }

    // Clear the pending SoC event interrupt in the FC ITC
    hal_itc_status_clr(1 << ARCHI_FC_EVT_SOC_EVT);
}

int main()
{   
    printf("uDMA GCD with interrupt example!\r\n");

    // Enable clock gating for uDMA GCD
    reg_val = *(volatile uint32_t *)0x1A102000u;
    *(volatile uint32_t *)0x1A102000u = reg_val | (1u << 8);

    // Initialize SoC event interrupt
    int irq_state = hal_irq_disable(); // Disable interrupt
    rt_irq_set_handler(ARCHI_FC_EVT_SOC_EVT, soc_event_handler); // Set SoC event handler interrupt
    hal_itc_enable_set(1 << ARCHI_FC_EVT_SOC_EVT); // Enable SoC event interrupt (Interrupt ID 26)
    hal_irq_restore(irq_state); // Enable interrupt
    *(volatile uint32_t *)(0x1A106008u) = ~0x00000004; // SoC event generator FC_MASK1 (Event ID 34)

    // Base address of uDMA peripherals
    // PER_ID 0 - Base 0x1A102080u
    // PER_ID 1 - Base 0x1A102100u
    // PER_ID 2 - Base 0x1A102180u
    // PER_ID 3 - Base 0x1A102200u
    // PER_ID 4 - Base 0x1A102280u
    // PER_ID 5 - Base 0x1A102300u
    // PER_ID 6 - Base 0x1A102380u
    // PER_ID 7 - Base 0x1A102400u
    // PER_ID 8 - Base 0x1A102480u - GCD

    ////////////////////////////////////////////////////////////////////////////
    // Testvector 1
    ////////////////////////////////////////////////////////////////////////////
    // Write data
    *(volatile uint32_t *)(0x1A102480u + 0x20u) = 35; // REG_DATA_A - BASEADDR+0x20
    *(volatile uint32_t *)(0x1A102480u + 0x24u) = 25; // REG_DATA_B - BASEADDR+0x24
    *(volatile uint32_t *)(0x1A102480u + 0x28u) = 0; // REG_GCD_CFG - BASEADDR+0x28
    
    // Wait for interrupt
    while (itrpt_triggered == 0) {
        hal_itc_wait_for_interrupt();
    }
    printf("Interrupt Flag: %d\r\n", itrpt_triggered);
    itrpt_triggered = 0;
    printf("Interrupt Flag After Clear: %d\r\n", itrpt_triggered);

    // Read data
    reg_val = *(volatile uint32_t *)(0x1A102480u + 0x2Cu); // REG_DATA_R - BASEADDR+0x2C
    printf("GCD(35,25)=%x\r\n", reg_val);

    ////////////////////////////////////////////////////////////////////////////
    // Testvector 2
    ////////////////////////////////////////////////////////////////////////////
    // Write data
    *(volatile uint32_t *)(0x1A102480u + 0x20u) = 128; // REG_DATA_A - BASEADDR+0x20
    *(volatile uint32_t *)(0x1A102480u + 0x24u) = 8; // REG_DATA_B - BASEADDR+0x24
    *(volatile uint32_t *)(0x1A102480u + 0x28u) = 0; // REG_GCD_CFG - BASEADDR+0x28
    
    // Wait for interrupt
    while (itrpt_triggered == 0) {
        hal_itc_wait_for_interrupt();
    }
    printf("Interrupt Flag: %d\r\n", itrpt_triggered);
    itrpt_triggered = 0;
    printf("Interrupt Flag After Clear: %d\r\n", itrpt_triggered);

    // Read data
    reg_val = *(volatile uint32_t *)(0x1A102480u + 0x2Cu); // REG_DATA_R - BASEADDR+0x2C
    printf("GCD(128,8)=%x\r\n", reg_val);

    ////////////////////////////////////////////////////////////////////////////
    // Testvector 3
    ////////////////////////////////////////////////////////////////////////////
    // Write data
    *(volatile uint32_t *)(0x1A102480u + 0x20u) = 1152; // REG_DATA_A - BASEADDR+0x20
    *(volatile uint32_t *)(0x1A102480u + 0x24u) = 471; // REG_DATA_B - BASEADDR+0x24
    *(volatile uint32_t *)(0x1A102480u + 0x28u) = 0; // REG_GCD_CFG - BASEADDR+0x28
    
    // Wait for interrupt
    while (itrpt_triggered == 0) {
        hal_itc_wait_for_interrupt();
    }
    printf("Interrupt Flag: %d\r\n", itrpt_triggered);
    itrpt_triggered = 0;
    printf("Interrupt Flag After Clear: %d\r\n", itrpt_triggered);

    // Read data
    reg_val = *(volatile uint32_t *)(0x1A102480u + 0x2Cu); // REG_DATA_R - BASEADDR+0x2C
    printf("GCD(1152,471)=%x\r\n", reg_val);

    pos_delay_busy_us(2000);
    
    return 0;
}

void pe_start(void)
{
}
