
_main:

;Escravo_spi.c,10 :: 		void main()
;Escravo_spi.c,12 :: 		cmcon=0x07;
	MOVLW      7
	MOVWF      CMCON+0
;Escravo_spi.c,13 :: 		option_reg=0x87;
	MOVLW      135
	MOVWF      OPTION_REG+0
;Escravo_spi.c,14 :: 		adcon1=0x06;
	MOVLW      6
	MOVWF      ADCON1+0
;Escravo_spi.c,16 :: 		trisa=0x00;
	CLRF       TRISA+0
;Escravo_spi.c,17 :: 		porta=0x00;
	CLRF       PORTA+0
;Escravo_spi.c,19 :: 		trisb=0x00;
	CLRF       TRISB+0
;Escravo_spi.c,20 :: 		portb=0x00;
	CLRF       PORTB+0
;Escravo_spi.c,22 :: 		spi1_init();
	CALL       _SPI1_Init+0
;Escravo_spi.c,24 :: 		NRF_CE_Direction=0x00;
	BCF        TRISB1_bit+0, BitPos(TRISB1_bit+0)
;Escravo_spi.c,25 :: 		NRF_CSN_direction=0x00;
	BCF        TRISB0_bit+0, BitPos(TRISB0_bit+0)
;Escravo_spi.c,26 :: 		delay_ms(100);
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main0:
	DECFSZ     R13+0, 1
	GOTO       L_main0
	DECFSZ     R12+0, 1
	GOTO       L_main0
	NOP
	NOP
;Escravo_spi.c,28 :: 		nrf_write(0x00, 0x0f);
	CLRF       FARG_nrf_write_reg+0
	MOVLW      15
	MOVWF      FARG_nrf_write_val+0
	CALL       _nrf_write+0
;Escravo_spi.c,29 :: 		nrf_write(0x01, 0x00);
	MOVLW      1
	MOVWF      FARG_nrf_write_reg+0
	CLRF       FARG_nrf_write_val+0
	CALL       _nrf_write+0
;Escravo_spi.c,30 :: 		nrf_write(0x05, 0x02);
	MOVLW      5
	MOVWF      FARG_nrf_write_reg+0
	MOVLW      2
	MOVWF      FARG_nrf_write_val+0
	CALL       _nrf_write+0
;Escravo_spi.c,31 :: 		nrf_write(0x11, 0x01);
	MOVLW      17
	MOVWF      FARG_nrf_write_reg+0
	MOVLW      1
	MOVWF      FARG_nrf_write_val+0
	CALL       _nrf_write+0
;Escravo_spi.c,33 :: 		NRF_CE=0x01;
	BSF        RB1_bit+0, BitPos(RB1_bit+0)
;Escravo_spi.c,34 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,36 :: 		while(1)
L_main1:
;Escravo_spi.c,38 :: 		NRF_CSN=0x00;
	BCF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,40 :: 		if(spi1_read(0x07) & 0x40)
	MOVLW      7
	MOVWF      FARG_SPI1_Read_buffer+0
	CALL       _SPI1_Read+0
	BTFSS      R0+0, 6
	GOTO       L_main3
;Escravo_spi.c,42 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,44 :: 		NRF_CSN=0x00;
	BCF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,45 :: 		SPI1_Write(0x61);
	MOVLW      97
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Escravo_spi.c,46 :: 		receiver= spi1_read(0);
	CLRF       FARG_SPI1_Read_buffer+0
	CALL       _SPI1_Read+0
	MOVF       R0+0, 0
	MOVWF      _receiver+0
;Escravo_spi.c,47 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,49 :: 		if(receiver==0x01)
	MOVF       R0+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main4
;Escravo_spi.c,50 :: 		rb7_bit=0x01;
	BSF        RB7_bit+0, BitPos(RB7_bit+0)
	GOTO       L_main5
L_main4:
;Escravo_spi.c,52 :: 		rb7_bit=0x00;
	BCF        RB7_bit+0, BitPos(RB7_bit+0)
L_main5:
;Escravo_spi.c,54 :: 		nrf_write(0x07, 0x40);
	MOVLW      7
	MOVWF      FARG_nrf_write_reg+0
	MOVLW      64
	MOVWF      FARG_nrf_write_val+0
	CALL       _nrf_write+0
;Escravo_spi.c,56 :: 		NRF_CSN=0x00;
	BCF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,57 :: 		spi1_write(0xe2);
	MOVLW      226
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Escravo_spi.c,58 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,60 :: 		}//end if
	GOTO       L_main6
L_main3:
;Escravo_spi.c,62 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
L_main6:
;Escravo_spi.c,64 :: 		delay_ms(10);
	MOVLW      13
	MOVWF      R12+0
	MOVLW      251
	MOVWF      R13+0
L_main7:
	DECFSZ     R13+0, 1
	GOTO       L_main7
	DECFSZ     R12+0, 1
	GOTO       L_main7
	NOP
	NOP
;Escravo_spi.c,66 :: 		}//end while
	GOTO       L_main1
;Escravo_spi.c,68 :: 		}//end main
L_end_main:
	GOTO       $+0
; end of _main

_nrf_write:

;Escravo_spi.c,70 :: 		void nrf_write(char reg, char val)
;Escravo_spi.c,72 :: 		NRF_CSN=0x00;
	BCF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,73 :: 		spi1_write(0x20 | reg);
	MOVLW      32
	IORWF      FARG_nrf_write_reg+0, 0
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Escravo_spi.c,74 :: 		spi1_write(val);
	MOVF       FARG_nrf_write_val+0, 0
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Escravo_spi.c,75 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Escravo_spi.c,77 :: 		}//end func
L_end_nrf_write:
	RETURN
; end of _nrf_write
