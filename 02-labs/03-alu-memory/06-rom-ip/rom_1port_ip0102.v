`timescale 1ns/1ps
// Renamed from rom_1port_ip.v; circuit behavior is unchanged.
module rom_1port_ip0102 (
    input wire clock,
    input wire clken,
    input wire [5:0] address,
    output wire [7:0] q
);
    altsyncram #(
        .operation_mode("ROM"),
        .width_a(8), .widthad_a(6), .numwords_a(64),
        .outdata_reg_a("UNREGISTERED"),
        .outdata_aclr_a("NONE"), .address_aclr_a("NONE"),
        .clock_enable_input_a("NORMAL"),
        .clock_enable_core_a("USE_INPUT_CLKEN"),
        .clock_enable_output_a("BYPASS"),
        .width_byteena_a(1), .ram_block_type("M9K"),
        .init_file("mem/ip_rom.mif"), .init_file_layout("PORT_A"),
        .intended_device_family("Cyclone IV E"),
        .lpm_type("altsyncram")
    ) storage (
        .clock0(clock), .clocken0(clken),
        .address_a(address), .data_a(8'h00), .wren_a(1'b0), .rden_a(1'b1),
        .byteena_a(1'b1), .addressstall_a(1'b0), .q_a(q),
        .clock1(1'b1), .clocken1(1'b1), .clocken2(1'b1), .clocken3(1'b1),
        .aclr0(1'b0), .aclr1(1'b0), .address_b(1'b0), .data_b(1'b0),
        .wren_b(1'b0), .rden_b(1'b1), .byteena_b(1'b1),
        .addressstall_b(1'b0), .q_b(), .eccstatus()
    );
endmodule
