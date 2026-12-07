/*
 * Contador de 8 bis para Tiny Tapeout
 * Cuenta con cada pulso de reloj y muestra el resultado de las 8 salidas
 */

`default_nettype none

module tt_um_danilo_contador (
    input wire [7:0] ui_in,         //entradas dedicadas
    output wire [7:0] uo_out,       //salidas dedicadas, aqui sale la cuenta
    input wire [7:0] uio_in,        //pines bidireccionales (entrada)
    output wire [7:0] uio_out,      //piunes bidereccionales (salida)
    output wire [7:0] uio_oe,       //habilita los bidireccionales como salida
    input wire        ena,          //en 1 cuando el chip está seleccionado
    input wire        clk,          //reloj
    input wire        rst_n         //reset, activo en 0
);

    reg [7:0]    cuenta;

    always @(posedge clk) begin
        if(!rst_n)
            cuenta <= 8'd0;                 //reset: resgresa a 0
        else if(ui_in[0])
            cuente <= cuenta + 8'd1;        //si la entrada 0 está en 1, cuenta
    end

    assign uo_out = cuenta;    //la cuante sake por las 8 salidas
    assign uio_out = 8'd0;    //no usamos los bidireccionales
    assign uio_oe = 8'd0;    //los dejamos como estradas

    //evita advertencias por entradas que no usamos
    wire _unused = &{ena, ui_in[7:1], uio_in, 1'b0};

endmodule
