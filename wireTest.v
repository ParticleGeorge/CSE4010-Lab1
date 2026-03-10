module wireTest (A,B,C);

    // testing circuits through sim using three dif wires
    input A; 
    output B;
    output C;

    assign B = A; // B and A equal 
    assign C = !A; // C is opposite of A

endmodule


