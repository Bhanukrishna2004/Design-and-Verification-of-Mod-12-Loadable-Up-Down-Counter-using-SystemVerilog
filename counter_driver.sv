class counter_driver;
   virtual counter_if.WR_DRV_MP wr_drv_if;

   counter_trans data2duv;

   mailbox #(counter_trans) gen2wr;  
   function new(virtual counter_if.WR_DRV_MP wr_drv_if,
                mailbox #(counter_trans) gen2wr);
      this.wr_drv_if = wr_drv_if;
      this.gen2wr    = gen2wr;
   endfunction: new

   virtual task drive();
      @(wr_drv_if.wr_drv_cb);
      wr_drv_if.wr_drv_cb.data_in    <= data2duv.data_in;
      wr_drv_if.wr_drv_cb.load 	     <= data2duv.load;
      wr_drv_if.wr_drv_cb.mode       <= data2duv.mode;         
   endtask: drive
	task reset_dut();
			wr_drv_if.wr_drv_cb.rst_in<=1'b1;
			//repeat(5)
			@(wr_drv_if.wr_drv_cb);
			wr_drv_if.wr_drv_cb.rst_in<=1'b0;
	endtask

   virtual task start();
      fork
	reset_dut();
         forever
            begin
               gen2wr.get(data2duv);
		data2duv.display("DATA FROM WRITE DRIVER");
               drive();
	//	$display("*********driver-write*****");
            end
      join_none
   endtask: start

endclass: counter_driver
