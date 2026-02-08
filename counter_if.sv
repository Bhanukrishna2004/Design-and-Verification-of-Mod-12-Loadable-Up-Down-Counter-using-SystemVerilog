interface counter_if(input bit clock);
	
	logic [3:0] data_in;
	logic [3:0] data_out;
	logic mode;
	logic load;
	logic rst_in;

	//write driver clocking block
	clocking wr_drv_cb@(posedge clock);
		default input #1 output #1;
		output data_in;
		output mode;
		output load;
		output rst_in;
	endclocking: wr_drv_cb

 	//write monitor clocking block
	clocking wr_mon_cb@(posedge clock);
		default input #1 output #1;
		input data_in;
		input mode;
		input load;
		input rst_in;
	endclocking: wr_mon_cb

 	//Read monitor clocking block
	clocking rd_mon_cb@(posedge clock);
     		default input #1 output #1;
     	 	input data_out;
	endclocking: rd_mon_cb

   //Write Driver modport
   modport WR_DRV_MP (clocking wr_drv_cb);

   //Write Monitor modport
   modport WR_MON_MP (clocking wr_mon_cb);

   //Read Monitor modport
   modport RD_MON_MP (clocking rd_mon_cb);
    

endinterface: counter_if

