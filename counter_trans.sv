class counter_trans;
	rand bit [3:0] data_in;
	rand bit mode;
	rand bit load;
	rand bit rst_in;
	logic [3:0] data_out;

	

	constraint C1 {data_in inside{[0:11]};}
     	constraint C2 {load dist {1:=30, 0:=70};}
      	constraint C3 {mode dist {0:=50, 1:=50};}
	constraint C4 {rst_in dist {1:=30, 0:=70};}


	virtual function void display(input string message);
      		$display("%s",message);
     		$display("\tData=%d",data_in);
      		$display("\tData_out= %d",data_out);
      		$display("\tLoad= %d",load);
      		$display("\tMode= %d",mode);
      		$display("\tReset= %d",rst_in);		
   endfunction: display

	function void post_randomize();
  	      	   this.display("\tRANDOMIZED DATA");
  	endfunction: post_randomize
endclass
	

