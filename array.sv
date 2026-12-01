module array_op;
byte byteA1[9:0];
byte byteA2[9:0];
initial begin
        foreach(byteA1[i]) begin
            byteA1[i]=$urandom_range(20,30);
        end
        foreach(byteA2[i]) begin
            byteA2[i]=$urandom_range(20,30);
        end
        $display("byteA1=%p",byteA1);
        $display("byteA2=%p",byteA2);
    
    
        if(byteA1==byteA2)
             $display("Both arrays matched");
        else 
             $display("Both arrays doesn't matched");
    
     
              byteA1=byteA2;
    
        $display("byteA1=%p",byteA1);
        $display("byteA2=%p",byteA2);
    
        if(byteA1==byteA2)
            $display("Both arrays matched");
        else 
            $display("Both arrays doesn't matched");
    end
    endmodule




