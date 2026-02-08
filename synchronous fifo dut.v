`timescale 1ns / 1ps

module syncrofifo #(parameter DEPTH =8, DWIDTH = 16)
               ( input [DWIDTH-1:0] din,
                input wtpin,
                input rtpin,
                input clk,
                input rst,
                output reg[DWIDTH-1:0] dout,
               output empty,full

    );
   localparam ADDR_WIDTH = $clog2(DEPTH);
   
   reg [DWIDTH-1:0] mem [0:DEPTH-1];
   
   reg [ADDR_WIDTH:0]wptr;
    reg [ADDR_WIDTH:0]rptr;
   
   
    always @ (posedge clk) begin // write code
        if (rst) begin
        wptr<=0;
        end
        else if (wtpin && !full)begin
        mem[wptr[ADDR_WIDTH - 1:0]]<= din;
        wptr <= wptr + 1'b1;
        end
        end
        
        always @(posedge clk)begin//read
            if (rst) begin
            rptr <= 0;
            dout <= 0;
       end
       else if (rtpin && !empty)begin
       dout <= mem [rptr[ADDR_WIDTH-1:0]];
       rptr <= rptr + 1'b1;
       end 
       end
       
    
    
     assign empty = (wptr == rptr);


     assign full =
        (wptr[ADDR_WIDTH]     != rptr[ADDR_WIDTH]) &&
        (wptr[ADDR_WIDTH-1:0] == rptr[ADDR_WIDTH-1:0]);

    
    
    
    
endmodule
