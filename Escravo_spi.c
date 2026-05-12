sbit NRF_CSN at rb0_bit;
sbit NRF_CE  at rb1_bit;
sbit NRF_CSN_direction at trisb0_bit;
sbit NRF_CE_Direction at trisb1_bit;

char receiver;

void nrf_write(char reg, char val);

void main() 
{
  cmcon=0x07;
  option_reg=0x87;
  adcon1=0x06;
  
  trisa=0x00;
  porta=0x00;
  
  trisb &= 0b00001111;
  portb &= 0b00001111;
  
  spi1_init();
  
  NRF_CE_Direction=0x00;
  NRF_CSN_direction=0x00;
  delay_ms(100);
  
  nrf_write(0x00, 0x0f);
  nrf_write(0x01, 0x00);
  nrf_write(0x05, 0x02);
  nrf_write(0x11, 0x01);
  
  NRF_CE=0x01;
  NRF_CSN=0x01;
  
  while(1)
  {
    NRF_CSN=0x00;
    
    if(spi1_read(0x07) & 0x40)
    {
       NRF_CSN=0x01;
       
       NRF_CSN=0x00;
       SPI1_Write(0x61);
       receiver= spi1_read(0);
       NRF_CSN=0x01;
       
       rb4_bit= (receiver & 0x01);
       rb5_bit= (receiver & 0x02) >> 1;
       rb6_bit= (receiver & 0x04) >> 2;
       rb7_bit= (receiver & 0x08) >> 3;

       //Limpeza
       nrf_write(0x07, 0x40);
       NRF_CSN=0x00;
       spi1_write(0xe2);
       NRF_CSN=0x01;
       
    }//end if
    else
       NRF_CSN=0x01;
       
    delay_ms(10);
  
  }//end while

}//end main

void nrf_write(char reg, char val)
{
    NRF_CSN=0x00;
    spi1_write(0x20 | reg);
    spi1_write(val);
    NRF_CSN=0x01;

}//end func