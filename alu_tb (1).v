`timescale 1ns/1ns
//Definir el modulo
module Cuasi_TB();
//2. Definir los componentes internos
    reg [3:0] A_tb;
    reg [3:0] B_tb;
    reg Sel_tb;
    
    
    wire [3:0] C_tb;

//assings, intancias, bloques secuenciales(initial, always)    
    Cuasi DUV (.A(A_tb), .B(B_tb), .sel(Sel_tb), .C(C_tb));

    initial begin
        
        A_tb = 4'd0;
        B_tb = 4'd0;
        Sel_tb = 1'b0;
        
        // Monitoreo de señales - Le pregunte a copilot para poder simular las 5 sumas y esto fue el resultado
        $monitor("Tiempo: %t | A=%d, B=%d, Sel=%b, C=%d", 
                 $time, A_tb, B_tb, Sel_tb, C_tb);
        
        
        // 8+6
        A_tb = 4'd8;
        B_tb = 4'd6;
        Sel_tb = 1'b0; 
        #100;
        
        Sel_tb = 1'b1; 
        #100;
        
        // 3+2
        A_tb = 4'd3;
        B_tb = 4'd2;
        Sel_tb = 1'b0; 
        #100;
        
        Sel_tb = 1'b1; 
        #100;
        
        // 1+1
        A_tb = 4'd1;
        B_tb = 4'd1;
        Sel_tb = 1'b0; 
        #100;
        
        Sel_tb = 1'b1; 
        #100;
        
        // 1+5
        A_tb = 4'd1;
        B_tb = 4'd5;
        Sel_tb = 1'b0; 
        #100;
        
        Sel_tb = 1'b1; 
        #100;
        
        // 10+2
        A_tb = 4'd10;
        B_tb = 4'd2;
        Sel_tb = 1'b0; 
        #100;
        
        Sel_tb = 1'b1; 
        #100;
        
        
        $finish;
    end
    
endmodule