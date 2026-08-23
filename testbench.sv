class apb_transaction;

    rand bit pwrite;
    rand bit [7:0] paddr;
    rand bit [7:0] pwdata;

    bit [7:0] prdata;
    bit pslverr;


    covergroup apb_cg;

        coverpoint pwrite {
            bins read = {0};
            bins write = {1};
        }


        coverpoint paddr {
            bins low_addr = {[0:85]};
            bins mid_addr = {[86:170]};
            bins high_addr = {[171:255]};
        }


        coverpoint pwdata {
            bins low_data = {[0:85]};
            bins mid_data = {[86:170]};
            bins high_data = {[171:255]};
        }


        cross paddr, pwdata;

    endgroup

    function new();

        apb_cg = new();

    endfunction
  
endclass



module tb;

    logic clk;

    apb_interface intf(clk);

    apb_slave dut(intf);

    apb_transaction tr;


    initial begin

        $dumpfile("apb_coverage.vcd");
        $dumpvars(0, tb);

    end


    initial begin

        clk = 0;

        forever #5 clk = ~clk;

    end


    initial begin

        tr = new();


        intf.presetn = 0;
        intf.psel = 0;
        intf.penable = 0;
        intf.pwrite = 0;
        intf.paddr = 0;
        intf.pwdata = 0;


        #20;

        intf.presetn = 1;


        repeat(50) begin

            if(tr.randomize()) begin

                intf.pwrite = tr.pwrite;
                intf.paddr = tr.paddr;
                intf.pwdata = tr.pwdata;


                @(posedge clk);

                intf.psel = 1;
                intf.penable = 0;


                @(posedge clk);

                intf.penable = 1;


                wait(intf.pready == 1);


                tr.prdata = intf.prdata;
                tr.pslverr = intf.pslverr;


                tr.apb_cg.sample();


                $display(
                    "PWRITE=%0d PADDR=%0d PWDATA=%0d PRDATA=%0d COVERAGE=%0.2f%%",
                    tr.pwrite,
                    tr.paddr,
                    tr.pwdata,
                    tr.prdata,
                    tr.apb_cg.get_coverage()
                );


                @(posedge clk);

                intf.psel = 0;
                intf.penable = 0;

            end

            else begin

                $display("Randomization failed");

            end

        end

        $display(
            "FINAL COVERAGE = %0.2f%%",
            tr.apb_cg.get_coverage()
        );

        #20;

        $finish;

    end

endmodule