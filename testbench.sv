// Code your testbench here
// or browse Examples
module tb;
  logic [7:0] array [$];
  int max_capacity = 3'd5;
  logic [3:0] max;
  logic [7:0] out_value;
  
  function void firstin(input logic [7:0]in); // using the .push_back()
    
    if($size(array) >= max_capacity) begin
      $display("FIFO is full");
      return;
    end
    array.push_back(in);
    $display(array);
  endfunction
  
    
  function void firstout();  // using the function .pop_front()    
    if($size(array) == 0) begin
      $display("FIFO is empty!");
      return;
    end   
      out_value = array.pop_front();
    endfunction
  
  
  
  initial begin
    $monitor("Time: %d | Value Out: %d", $time, out_value);
    #1
    firstin(8'd5);  // will display the array with the value 5
    firstin(8'd8); // will add the valye 8 to the array 
    firstout(); // will output 5 since first in first out
    
    #1
    firstout(); // then output is 8
	

    
    
  end
  
  
  
endmodule
