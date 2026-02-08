class counter_sb;
  event DONE; 

  int data_verified = 0;
   int rm_data_count = 0;
   int mon_data_count = 0;

   counter_trans rc_data;  
   counter_trans sb_data;
   counter_trans cov_data;

   mailbox #(counter_trans) rm2sb;      
   mailbox #(counter_trans) rdmon2sb;   
   
   covergroup counter_coverage;

	Reset 		: coverpoint cov_data.rst_in;
	Load  		: coverpoint cov_data.load;
	Mode  		: coverpoint cov_data.mode;
	Datain		: coverpoint cov_data.data_in { bins data_in ={[0:11]};}
	Dataout		: coverpoint cov_data.data_out { bins data_out ={[0:11]};}
	loadXdatain	: cross Load,Datain;
	modeXloadXdatain: cross Mode,Load,Datain;
   endgroup : counter_coverage
                       
   function new(mailbox #(counter_trans) rm2sb,
                mailbox #(counter_trans) rdmon2sb);
      this.rm2sb    = rm2sb;
      this.rdmon2sb = rdmon2sb;
      counter_coverage  = new;    
   endfunction: new

   virtual task start();
      fork
         while(1)
		begin
			rm2sb.get(sb_data);
				rm_data_count++;
			rdmon2sb.get(rc_data);
				mon_data_count++;
			check(sb_data);
		end
       join_none
   endtask: start

   virtual task check(counter_trans sb_data);
    
      if(sb_data.data_out == rc_data.data_out) 
          $display("Random data is Matched");
       else 
               $display("Random data is not Matched");
	$display("read_mon%0d==rm_mon%0d",rc_data.data_out, sb_data.data_out);  
	    cov_data= new sb_data;
	    counter_coverage.sample();

	data_verified++;
	if(data_verified >= no_of_transactions)
	begin
$display("pppppppppppppp");
		-> DONE;
$display("'''''''''''''''''''''''''''''''");
	end
    
   endtask: check
 
   virtual function void report();
      $display(" ------------------------ SCOREBOARD REPORT ----------------------- \n ");
      $display(" %0d rmdata",rc_data);
     $display(" %0d data verified",data_verified);
      $display(" ------------------------------------------------------------------ \n ");
   endfunction: report
    
endclass: counter_sb
