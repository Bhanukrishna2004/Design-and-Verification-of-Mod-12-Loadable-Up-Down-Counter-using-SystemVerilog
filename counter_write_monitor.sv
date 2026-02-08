class counter_write_monitor;

   virtual counter_if.WR_MON_MP wr_mon_if;

   counter_trans wrdata;
   counter_trans data2rm;

   mailbox #(counter_trans) mon2rm;

   function new(virtual counter_if.WR_MON_MP wr_mon_if,
                mailbox #(counter_trans) mon2rm);
      this.wr_mon_if = wr_mon_if;
      this.mon2rm    = mon2rm;
      this.wrdata    = new;
   endfunction: new


   virtual task monitor();
      @(wr_mon_if.wr_mon_cb);
      begin
         wrdata.mode= wr_mon_if.wr_mon_cb.mode;
         wrdata.load =  wr_mon_if.wr_mon_cb.load;
         wrdata.data_in= wr_mon_if.wr_mon_cb.data_in;
	//$display("******monitor write*****");
         wrdata.display("DATA FROM WRITE MONITOR");
      
      end
   endtask: monitor
   
   
   virtual task start();
      fork
         forever
            begin
               monitor();           
               data2rm = new wrdata;
               mon2rm.put(data2rm);
            end
      join_none
   endtask: start

endclass:counter_write_monitor
