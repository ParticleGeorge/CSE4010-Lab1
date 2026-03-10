`timescale 1ns / 1ns // set the time interval
`include "wireTest2.v" // including the module we created

module wireTest2_tb;

reg W; // input wire
reg X; // input wire
wire Y; // output wire
wire Z; // output wire

wireTest2 uut (W,X,Y,Z); //creating an instance of wiretest2 from module

initial begin

    $dumpfile("wireTest2_tb.vcd"); // puts output of results of test in file below
    $dumpvars(0, wireTest2_tb);
    W = 0; // set W and X to 0
    X = 0;
    #20 // wait 20 nano seconds before next change of wire

    W = 1; // set W to 1
    #20

    X = 1; // set X to 1
    #20

    W = 0; // set W to 0
    #20

    X = 0; // set X to 0
    #20

    $display("Wire test complete!"); // last string display

end

endmodule // end code
