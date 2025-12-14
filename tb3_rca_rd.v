module tb3_rca_rd();
reg [3:0] a,b;
reg cin;
wire ca;
wire [3:0]s;

rca_rd dut(a,b,cin,s,ca);
integer i,seed;
initial
begin
cin=1'b0;
seed=32'h1234_ABCD;
for(i=0;i<50;i=i+1)
begin
a=$random(seed); b=$random(seed);
#10;
end
#10;
$stop();
end
endmodule
