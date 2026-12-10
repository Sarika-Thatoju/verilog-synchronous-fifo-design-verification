
`timescale 1ns/1ps

module tb_sync_fifo;

    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full;
    wire empty;

    sync_fifo dut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    task write_data;
        input [7:0] value;
        begin
            @(negedge clk);
            data_in = value;
            wr_en = 1;
            rd_en = 0;
            @(negedge clk);
            wr_en = 0;
        end
    endtask

    task read_data;
        begin
            @(negedge clk);
            wr_en = 0;
            rd_en = 1;
            @(negedge clk);
            rd_en = 0;
            #1;
            $display("Read data = %h", data_out);
        end
    endtask

    initial begin
        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        $dumpfile("fifo.vcd");
        $dumpvars(0, tb_sync_fifo);

        #12;
        rst = 0;

        // Test 1: Empty after reset
        if (!empty)
            $display("FAIL: FIFO should be empty");
        else
            $display("PASS: Reset test");

        // Test 2: Write data
        write_data(8'h11);
        write_data(8'h22);
        write_data(8'h33);
        write_data(8'h44);

        // Test 3: Full condition
        if (!full)
            $display("FAIL: FIFO should be full");
        else
            $display("PASS: Full condition");

        // Test 4: Overflow protection
        write_data(8'h55);

        if (!full)
            $display("FAIL: Overflow handling");
        else
            $display("PASS: Overflow blocked");

        // Test 5: Read FIFO data
        read_data();
        read_data();
        read_data();
        read_data();

        // Test 6: Empty condition
        if (!empty)
            $display("FAIL: FIFO should be empty");
        else
            $display("PASS: Empty condition");

        // Test 7: Underflow protection
        read_data();

        if (!empty)
            $display("FAIL: Underflow handling");
        else
            $display("PASS: Underflow blocked");

        $display("FIFO TEST COMPLETED");

        #20;
        $finish;
    end

endmodule
