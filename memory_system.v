module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
);

    // Demuxes

    demux_byte data_demux(
        .In(data),
        .Sel(addr)
    );

    demux_bit store_demux(
        .In(store),
        .Sel(addr)
    );

    // Memory Bytes

    byte_memory byte_1(
        .data(data_demux.Y1),
        .store(store_demux.Y1)
    );

    byte_memory byte_2(
        .data(data_demux.Y2),
        .store(store_demux.Y2)
    );

    byte_memory byte_3(
        .data(data_demux.Y3),
        .store(store_demux.Y3)
    );

    byte_memory byte_4(
        .data(data_demux.Y4),
        .store(store_demux.Y4)
    );

    // Mux

    mux_byte memory_mux(
        .Sel(addr),
        .A(byte_1.memory),
        .B(byte_2.memory),
        .C(byte_3.memory),
        .D(byte_4.memory),
        .Y(memory)
    );

endmodule