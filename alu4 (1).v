//Sumador Rodrigo Sanchez Rivera
`timescale 1ns/1ns
//Definición del modulo y E/S
module Cuasi(input [3:0]A, input [3:0]B, input sel, output reg[3:0]C);
//2. Definición de componentes internos

//3. assing, instancias, bloques secuenciales (initial, always)
always @*
begin
  case(sel)
		1'b0:
			begin
				C=A+B;
			end
		1'b1: 
			begin
				C=A&B;
			end
	  endcase

end
endmodule


