`timescale 1ns / 1ns // set the time interval
`include "wireTest.v" // including the module we created

module wireTest_tb;

reg A; // input wire
wire B; // output wire
wire C; // output wire

wireTest uut (A, B, C); //creating an instance of wiretest from module

initial begin

    $dumpfile("wireTest_tb.vcd"); // puts output of results of test in file below
    $dumpvars(0, wireTest_tb);

    A = 0; // only have one input file
    #20 // wait 20 nano seconds before next change of wire

    A = 1; // same thing as above, this will change B and C wires
    #20

    A = 0;
    #20

    A = 1;
    #20

    $display("Wire test complete!"); // last string display

end

endmodule // end code


