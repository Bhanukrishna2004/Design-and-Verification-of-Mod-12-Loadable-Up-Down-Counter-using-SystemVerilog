class counter_ref_model;
   
   counter_trans wrmon_data;
 
   static logic [3:0] ref_count=0;

   
   mailbox #(counter_trans) wrmon2rm;
   mailbox #(counter_trans) rm2sb;

   function new(mailbox #(counter_trans) wrmon2rm,
                mailbox #(counter_trans) rm2sb);
      this.wrmon2rm = wrmon2rm;
      this.rm2sb = rm2sb;
   endfunction: new
   
   virtual task counter_mod(counter_trans model_counter);
   begin
	if(model_counter.rst_in==1)
		ref_count<=4'b0;
	else if(model_counter.load)
		ref_count <= model_counter.data_in;
	else 
	begin
		if(model_counter.mode==1)
		begin
			if(ref_count==4'd11)	
				ref_count<=4'b0000;
			else
				ref_count <= ref_count+1'b1;
		end
		else 
		begin
			if(ref_count==4'd0)
				ref_count<=4'd11;
			else
				ref_count<=ref_count-1'b1;
		end
	end
   end
   endtask

   virtual task start();
	fork
		begin
			forever
			begin
			wrmon2rm.get(wrmon_data);
			wrmon_data.display("DATA FROM REF MODEL");
			counter_mod(wrmon_data);
			wrmon_data.data_out=ref_count;
			rm2sb.put(wrmon_data);
			end
		end
	join_none
   endtask
endclass
