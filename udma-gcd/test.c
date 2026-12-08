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

uint32_t reg_val;

int main()
{   
    printf("uDMA GCD example!\r\n");

    // Enable clock gating for uDMA GCD
    reg_val = *(volatile uint32_t *)0x1A102000u;
    *(volatile uint32_t *)0x1A102000u = reg_val | (1u << 8);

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

    // Write data
    *(volatile uint32_t *)(0x1A102480u + 0x20u) = 35; // REG_DATA_A - BASEADDR+0x20
    *(volatile uint32_t *)(0x1A102480u + 0x24u) = 25; // REG_DATA_B - BASEADDR+0x24
    *(volatile uint32_t *)(0x1A102480u + 0x28u) = 0; // REG_GCD_CFG - BASEADDR+0x28
    
    pos_delay_busy_us(10);

    // Read data
    reg_val = *(volatile uint32_t *)(0x1A102480u + 0x2Cu); // REG_DATA_R - BASEADDR+0x2C
    printf("R=%x\r\n", reg_val);

    // Write data
    *(volatile uint32_t *)(0x1A102480u + 0x20u) = 128; // REG_DATA_A - BASEADDR+0x20
    *(volatile uint32_t *)(0x1A102480u + 0x24u) = 8; // REG_DATA_B - BASEADDR+0x24
    *(volatile uint32_t *)(0x1A102480u + 0x28u) = 0; // REG_GCD_CFG - BASEADDR+0x28
    
    pos_delay_busy_us(10);

    // Read data
    reg_val = *(volatile uint32_t *)(0x1A102480u + 0x2Cu); // REG_DATA_R - BASEADDR+0x2C
    printf("R=%x\r\n", reg_val);
    
    // Write data
    *(volatile uint32_t *)(0x1A102480u + 0x20u) = 1152; // REG_DATA_A - BASEADDR+0x20
    *(volatile uint32_t *)(0x1A102480u + 0x24u) = 471; // REG_DATA_B - BASEADDR+0x24
    *(volatile uint32_t *)(0x1A102480u + 0x28u) = 0; // REG_GCD_CFG - BASEADDR+0x28
    
    pos_delay_busy_us(10);

    // Read data
    reg_val = *(volatile uint32_t *)(0x1A102480u + 0x2Cu); // REG_DATA_R - BASEADDR+0x2C
    printf("R=%x\r\n", reg_val);

    pos_delay_busy_us(2000);
    
    return 0;
}

void pe_start(void)
{
}
