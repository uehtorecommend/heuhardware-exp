`timescale 1ns/1ps
// Lesson 4, slide 4. Exercise all 13 paths using only the public DUT ports.
// Apply one command per falling edge and sample after the next rising edge.
module tb_bus_paths;
    localparam [1:0] KEY = 2'd0, REG1 = 2'd1, REG2 = 2'd2, RAM = 2'd3;
    // {ld_ar, ld_r1, ld_r2, ld_ir, ld_led, read_en, write_en}
    localparam [6:0] SET_AR = 7'b1000000, LOAD_R1 = 7'b0100000,
                     LOAD_R2 = 7'b0010000, LOAD_LED = 7'b0000100,
                     READ_RAM = 7'b0000010, WRITE_RAM = 7'b0000001;

    reg clk = 0, rst = 0;
    reg [7:0] key = 0;
    reg [1:0] sel = KEY;
    reg [6:0] cmd = 0;
    wire [7:0] ar, r1, r2, ir, led, bus, ram_q;
    integer passed = 0;

    bus_lab0102 dut (
        .clk(clk), .rst(rst), .key(key), .sel(sel),
        .ld_ar(cmd[6]), .ld_r1(cmd[5]), .ld_r2(cmd[4]),
        .ld_ir(cmd[3]), .ld_led(cmd[2]), .read_en(cmd[1]), .write_en(cmd[0]),
        .ar(ar), .r1(r1), .r2(r2), .ir(ir), .led(led), .bus(bus), .ram_q(ram_q)
    );

    always #10 clk = ~clk;

    task automatic step(input [1:0] src, input [6:0] action, input [7:0] value);
        reg [7:0] want_ar, want_r1, want_r2, want_led;
        begin
            @(negedge clk);
            want_ar  = (action == SET_AR)   ? value : ar;
            want_r1  = (action == LOAD_R1)  ? value : r1;
            want_r2  = (action == LOAD_R2)  ? value : r2;
            want_led = (action == LOAD_LED) ? value : led;
            key = (src == KEY) ? value : ~value;
            sel = src;
            cmd = action;
            #1;
            if (bus !== value)
                $fatal(1, "path %0d: sel=%0d bus=%02h, expected %02h",
                       passed+1, src, bus, value);
            @(posedge clk);
            #1;
            if ({ar,r1,r2,ir,led} !== {want_ar,want_r1,want_r2,8'h00,want_led})
                $fatal(1, "path %0d: cmd=%07b AR/R1/R2/IR/LED=%02h/%02h/%02h/%02h/%02h, expected %02h/%02h/%02h/00/%02h",
                       passed+1, action, ar, r1, r2, ir, led, want_ar, want_r1, want_r2, want_led);
        end
    endtask

    // The address must be captured before the read. RAM is not reset by rst.
    task automatic read_word(input [7:0] address, input [7:0] value);
        begin
            step(KEY, SET_AR, address);
            step(KEY, READ_RAM, 8'h00);
            if (ram_q !== value)
                $fatal(1, "path %0d: RAM[%02h]=%02h, expected %02h",
                       passed+1, address, ram_q, value);
        end
    endtask

    task automatic store(input [1:0] src, input [7:0] address, input [7:0] value);
        begin
            step(KEY, SET_AR, address);
            step(src, WRITE_RAM, value);
            read_word(address, value);
        end
    endtask

    task automatic mark(input string path_name);
        begin
            passed = passed + 1;
            $display("PASS %0d/13  %s", passed, path_name);
        end
    endtask

    initial begin
        rst = 1;
        repeat (2) @(posedge clk);
        #1;
        if ({ar,r1,r2,ir,led} !== 40'b0)
            $fatal(1, "register reset failed");
        @(negedge clk);
        rst = 0;

        step(KEY, LOAD_R1, 8'h31);
        mark("KEY -> R1");
        step(KEY, LOAD_R2, 8'h6C);
        mark("KEY -> R2");
        store(KEY, 8'h80, 8'hA5);
        mark("KEY -> RAM[80]");

        read_word(8'h80, 8'hA5);
        step(RAM, LOAD_R1, 8'hA5);
        mark("RAM[80] -> R1");
        store(KEY, 8'h83, 8'h3C);
        step(RAM, LOAD_R2, 8'h3C);
        mark("RAM[83] -> R2");

        step(KEY, LOAD_R1, 8'h96);
        store(REG1, 8'h81, 8'h96);
        mark("R1 -> RAM[81]");
        step(KEY, LOAD_R2, 8'h5A);
        store(REG2, 8'h82, 8'h5A);
        mark("R2 -> RAM[82]");

        step(REG1, LOAD_R2, 8'h96);
        mark("R1 -> R2");
        step(KEY, LOAD_R2, 8'h67);
        step(REG2, LOAD_R1, 8'h67);
        mark("R2 -> R1");

        step(KEY, LOAD_R2, 8'h89);
        step(REG1, LOAD_LED, 8'h67);
        mark("R1 -> LED");
        step(REG2, LOAD_LED, 8'h89);
        mark("R2 -> LED");

        // Read each address again after all writes to catch address aliasing.
        read_word(8'h80, 8'hA5);
        read_word(8'h81, 8'h96);
        read_word(8'h83, 8'h3C);
        read_word(8'h82, 8'h5A);
        step(RAM, LOAD_LED, 8'h5A);
        mark("RAM[82] -> LED");
        step(KEY, LOAD_LED, 8'hFE);
        mark("KEY -> LED");

        if (passed != 13) $fatal(1, "incomplete coverage");
        $display("PASS: all 13 bus paths");
        $finish;
    end

    initial begin
        #10000;
        $fatal(1, "timeout after %0d paths", passed);
    end
endmodule
