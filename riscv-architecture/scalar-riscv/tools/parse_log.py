import sys
import os
from collections import defaultdict

def get_opcode_category(op):
    """Categorises standard RISC-V opcodes into functional pipeline families."""
    # Handle compressed instruction variants (e.g., c.lw -> lw, c.addi -> addi)
    if op.startswith("c."):
        op = op[2:]
        
    mem_ops = ['lw', 'ld', 'lh', 'lb', 'sw', 'sd', 'sh', 'sb', 'flw', 'fld', 'fsw', 'fsd', 'lwu', 'lbu', 'lhu']
    arith_logic = ['add', 'addi', 'sub', 'subw', 'addw', 'addiw', 'lui', 'auipc', 'sll', 'slli', 'sllw', 'slliw', 
                   'srl', 'srli', 'srlw', 'srliw', 'sra', 'srai', 'sraw', 'sraiw', 'and', 'andi', 'or', 'ori', 
                   'xor', 'xori', 'li', 'mv', 'slt', 'slti', 'sltu', 'sltiu']
    math_ext = ['mul', 'mulh', 'mulhu', 'mulhsu', 'div', 'divu', 'rem', 'remu', 'mulw', 'divw', 'divuw', 'remw', 'remuw']
    control_flow = ['beq', 'bne', 'blt', 'bge', 'bltu', 'bgeu', 'jal', 'jalr', 'j', 'jr', 'call', 'ret', 'beqz', 'bnez']
    fpu_ops = ['fadd', 'fsub', 'fmul', 'fdiv', 'fsqrt', 'fmadd', 'fmsub', 'fnmadd', 'fnmsub', 'fmax', 'fmin', 'fcvt', 'feq', 'flt', 'fle']
    system_ops = ['ecall', 'ebreak', 'csrrw', 'csrrs', 'csrrc', 'csrrwi', 'csrrsi', 'csrrci', 'mret', 'sret', 'wfi', 'fence', 'fence.i']

    if op in mem_ops:       return "Memory Operations (Loads/Stores)"
    if op in arith_logic:   return "Scalar Arithmetic & Logic"
    if op in math_ext:      return "Hardware Math (Multiply/Divide)"
    if op in control_flow:  return "Control Flow (Branches/Jumps)"
    if op in fpu_ops:       return "Floating Point Unit (FPU)"
    if op in system_ops:    return "System / CSR / Environment"
    return f"Extension / Other Opcode ({op})"

def parse_dedicated_commit_log(file_path):
    if not os.path.exists(file_path):
        print(f"❌ Error: File '{file_path}' not found.")
        sys.exit(1)

    opcode_profile = defaultdict(int)
    total_instructions = 0
    

    # Streaming mode avoids loading massive files into RAM
    with open(file_path, 'r', encoding='utf-8', errors='ignore') as file:
        for line in file:
            # Quick target filtering: Spike lines look like: core   0: 0x... (0x...) opcode operands
            if ')' not in line: 
                continue
                
            try:
                # Split right after the instruction hex payload closing bracket
                instruction_payload = line.split(')')[-1].strip().split()
                if not instruction_payload: 
                    continue
                    
                # The first word after the hex value bracket is always the base opcode string
                opcode = instruction_payload[0].lower()
                
                # Protect database counters against rogue terminal noise strings
                if opcode in ['pc', 'core', 'cycle', 'cycles', 'dasm']: 
                    continue
                
                opcode_profile[opcode] += 1
                total_instructions += 1
            except Exception:
                continue

    if total_instructions == 0:
        print(f"⚠️ Error: No valid instruction execution streams could be extracted from '{file_path}'.")
        return

    # Calculate Aggregated Functional Groups
    category_mix = defaultdict(int)
    for op, count in opcode_profile.items():
        cat = get_opcode_category(op)
        category_mix[cat] += count

    # Render Final Performance Tables
    print("\n" + "=" * 80)
    print(f"📊 DEDICATED SPIKE COMMIT LOG PERFORMANCE SUMMARY")
    print("=" * 80)
    print(f"File Source                 : {os.path.basename(file_path)}")
    print(f"Total Decoded Executions    : {total_instructions:,} instructions")
    print("-" * 80)
    
    print("\n📋 TABLE 1: INSTRUCTION CLASS PROCESSING MIX")
    print(f"|{'-'*40}|{'-'*20}|{'-'*15}|")
    print(f"| {'Instruction Functional Family':<38} | {'Execution Count':<18} | {'Share (%)':<13} |")
    print(f"|{'-'*40}|{'-'*20}|{'-'*15}|")
    for cat, count in sorted(category_mix.items(), key=lambda x: x[1], reverse=True):
        pct = (count / total_instructions) * 100
        print(f"| {cat:<38} | {count:>18,} | {pct:>12.2f}% |")
    print(f"|{'-'*40}|{'-'*20}|{'-'*15}|")

    print("\n🔥 TABLE 2: TOP 10 MOST EXECUTED INDIVIDUAL OPCODES")
    print(f"|{'-'*6}|{'-'*20}|{'-'*24}|{'-'*15}|{'-'*9}|")
    print(f"| {'Rank':<4} | {'Opcode Structure':<18} | {'Functional Target':<22} | {'Count':<13} | {'Share':<7} |")
    print(f"|{'-'*6}|{'-'*20}|{'-'*24}|{'-'*15}|{'-'*9}|")
    
    sorted_opcodes = sorted(opcode_profile.items(), key=lambda x: x[1], reverse=True)[:10]
    for rank, (op, count) in enumerate(sorted_opcodes, 1):
        pct = (count / total_instructions) * 100
        family_label = get_opcode_category(op).split(' (')[0] # Shorten long category titles for the layout
        if len(family_label) > 22: family_label = family_label[:19] + "..."
        print(f"| #{rank:<3} | {op:<18} | {family_label:<22} | {count:>13,} | {pct:>6.2f}% |")
    print(f"|{'-'*6}|{'-'*20}|{'-'*24}|{'-'*15}|{'-'*9}|")
    print("=" * 80 + "\n")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python parse_commit.py <your_commit_log_file.log>")
        sys.exit(0)
        
    parse_dedicated_commit_log(sys.argv[1])
