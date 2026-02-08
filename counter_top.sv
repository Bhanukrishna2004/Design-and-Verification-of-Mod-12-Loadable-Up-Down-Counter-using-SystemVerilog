
module counter_top();

   import counter_pkg::*;   
	
        reg clock;
 	counter_if DUV_IF(clock); 
   counter_test test;
   
   counter DUV (.clock(clock),
                 .data_in(DUV_IF.data_in),
                 .data_out(DUV_IF.data_out),
                 .load(DUV_IF.load),
                 .mode(DUV_IF.mode),
                 .rst_in(DUV_IF.rst_in)
                ); 

   initial
      begin
         clock = 1'b0;
         forever #10 clock = ~clock;
	      
end
   initial
	begin
		
		`ifdef VCS
		$fsdbDumpvars(0, counter_top);
		`endif
    
         if($test$plusargs("TEST1"))
            begin
               test = new(DUV_IF,DUV_IF, DUV_IF);
               no_of_transactions = 200;
              test .build();
               test.run();
               $finish;
            end
      end
endmodule
