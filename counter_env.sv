class counter_env;

	virtual counter_if.WR_DRV_MP wr_drv_if;
	virtual counter_if.WR_MON_MP wr_mon_if;
	virtual counter_if.RD_MON_MP rd_mon_if;
	
	mailbox #(counter_trans)gen2dr = new();
	//mailbox #(counter_trans)rmon2rm = new();
	mailbox #(counter_trans)wmon2rm = new();
	mailbox #(counter_trans)rd2sb = new();
	mailbox #(counter_trans)rm2sb = new();


	counter_gen		gen_h;
	counter_driver		wr_drv_h;
	counter_write_monitor	wr_mon_h;
	counter_read_monitor	rd_mon_h;
	counter_ref_model	ref_mod_h;
	counter_sb	        sb_h; 

	function new (	virtual counter_if.WR_DRV_MP wr_drv_if, 
			virtual counter_if.WR_MON_MP wr_mon_if, 
			virtual counter_if.RD_MON_MP rd_mon_if); 
			
		this.wr_drv_if = wr_drv_if;
		this.wr_mon_if = wr_mon_if;
		this.rd_mon_if = rd_mon_if;

	endfunction : new

	virtual task build;

		gen_h = new(gen2dr);

		wr_drv_h = new(wr_drv_if,gen2dr);

		wr_mon_h = new (wr_mon_if,wmon2rm);

		rd_mon_h = new(rd_mon_if,rd2sb);

		ref_mod_h = new (wmon2rm,rm2sb);

		sb_h = new (rm2sb,rd2sb);

	endtask: build                         

	task start();
		gen_h.start();
		wr_drv_h.start();
		wr_mon_h.start();
		rd_mon_h.start();
		ref_mod_h.start();
		sb_h.start();
	endtask

  virtual task stop();
      wait(sb_h.DONE.triggered);
   endtask : stop 
/*	virtual task reset_dut();
			wr_drv_if.wr_drv_cb.rst_in<=1'b1;
			repeat(4)
			@(wr_drv_if.wr_drv_cb);
			wr_drv_if.wr_drv_cb.rst_in<=1'b0;
	endtask*/

	virtual task run();
	//	reset_dut();
		start();
		stop();
		sb_h.report();
	endtask
endclass : counter_env
