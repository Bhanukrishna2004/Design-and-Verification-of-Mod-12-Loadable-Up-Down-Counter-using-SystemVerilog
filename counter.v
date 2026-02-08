module counter(input clock,input [3:0]data_in,input load,mode,rst_in,output reg[3:0] data_out);
  always @(posedge clock)
    begin
      if(rst_in)
        data_out<= 4'b0000;
      else if(load)
        data_out<=data_in;
      else 
      begin
	if(mode==1'b1)
	begin
          if(data_out==4'd11)
            data_out<=4'b0;
          else
            data_out<=data_out+1'b1;
        end
      	else
        begin
          if(data_out==4'd0)
            data_out<=4'd11;
          else
            data_out<=data_out-1'b1;
        end
    end
    end
endmodule
