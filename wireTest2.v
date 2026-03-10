module wireTest2 (W,X,Y,Z);

    // testing circuits through sim using four dif wires
    input W;
    input X; 
    output Y;
    output Z;

    assign Y = ~X; // Y is equal to the negation of X
    assign Z = ~Y; // Z is equal to the negation of Y

endmodule
