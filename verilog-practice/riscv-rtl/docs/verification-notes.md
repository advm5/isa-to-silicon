# Verification Notes

## 1. Nonblocking Assignments and Testbench Timing

The register file uses a nonblocking assignment:

registers[rd] <= write_data;

A testbench check made immediately at `@(posedge clk)` can occur before the NBA
update has completed.

Therefore, when checking a value written on a clock edge, allow the NBA update
to complete:

@(posedge clk);
#1;
check(registers[rd]);

### Important lesson

When manually modifying internal sequential state in a testbench, avoid doing so
at the exact same simulation time as a clock edge. This can race with a pending
NBA update.

**Rule to remember:** account for NBA scheduling when observing sequential state
after a clock edge.