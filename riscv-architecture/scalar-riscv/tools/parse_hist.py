import sys
import os
from collections import defaultdict

def parse_pure_hist(file_path):
    """Parses raw loop address frequencies from dedicated history files."""
    address_profile = defaultdict(int)
    total_instructions = 0
    if not file_path or not os.path.exists(file_path):
        return address_profile, 0

    with open(file_path, 'r', encoding='utf-8', errors='ignore') as file:
        for line in file:
            tokens = line.strip().split()
            if len(tokens) != 2: continue
            addr_token = tokens[0].lower()
            count_token = tokens[1]
            try:
                count = int(count_token)
                if "dasm(" in addr_token: addr_token = addr_token.replace("dasm(", "").replace(")", "")
                if addr_token.startswith("0x"): addr_token = addr_token[2:]
                if addr_token in ['pc', 'core', 'cycle', 'cycles', 'dasm', 'addr']: continue

                address_profile[addr_token] += count
                total_instructions += count
            except ValueError: continue
    return address_profile, total_instructions

def parse_pure_cache(file_path):
    """Parses text statistics directly from independent cache summary dump files."""
    cache_metrics = {
        "d_reads": 0, "d_read_misses": 0, "d_writes": 0, "d_write_misses": 0,
        "i_fetches": 0, "i_fetch_misses": 0, "has_cache_data": False
    }
    if not file_path or not os.path.exists(file_path):
        return cache_metrics

    with open(file_path, 'r', encoding='utf-8', errors='ignore') as file:
        for line in file:
            line_lower = line.strip().lower()
            if "miss:" in line_lower:
                tokens = line_lower.replace(",", "").replace(":", "").split()
                try:
                    if "read" in tokens:
                        cache_metrics["d_reads"] = int(tokens[-3])
                        cache_metrics["d_read_misses"] = int(tokens[-1])
                        cache_metrics["has_cache_data"] = True
                    elif "write" in tokens:
                        cache_metrics["d_writes"] = int(tokens[-3])
                        cache_metrics["d_write_misses"] = int(tokens[-1])
                        cache_metrics["has_cache_data"] = True
                    elif "fetch" in tokens:
                        cache_metrics["i_fetches"] = int(tokens[-3])
                        cache_metrics["i_fetch_misses"] = int(tokens[-1])
                        cache_metrics["has_cache_data"] = True
                except (ValueError, IndexError): pass
    return cache_metrics

def compute_cache_stats(cache_data):
    """
    NOTE ON SCOPE: Spike is a *functional* simulator. It reports instruction
    counts and, if you configure --ic/--dc, cache hit/miss counts based on
    the access pattern it observes. It does NOT model pipeline timing,
    stalls, forwarding, or issue width -- so there is no real "cycle count"
    or "CPI" hiding in this data for us to compute. Any number we produced
    for that would only be as good as a stall-penalty constant we invented
    ourselves, which isn't a measurement -- it's a guess dressed as one.
    For real cycle-accurate timing you'd need a timing-level simulator
    (e.g. gem5) or actual hardware. This function reports only what Spike
    actually measured: miss rates.
    """
    if not cache_data["has_cache_data"]:
        return 0.0, 0.0
    total_d_misses = cache_data["d_read_misses"] + cache_data["d_write_misses"]
    total_i_misses = cache_data["i_fetch_misses"]

    d_total = cache_data["d_reads"] + cache_data["d_writes"]
    d_miss_rate = (total_d_misses / d_total * 100) if d_total > 0 else 0.0
    i_miss_rate = (total_i_misses / cache_data["i_fetches"] * 100) if cache_data["i_fetches"] > 0 else 0.0

    return d_miss_rate, i_miss_rate

def execute_analysis_matrix(h_a, c_a, h_b, c_b):
    prof_a, total_a = parse_pure_hist(h_a)
    cache_a = parse_pure_cache(c_a)
    prof_b, total_b = parse_pure_hist(h_b)
    cache_b = parse_pure_cache(c_b)

    d_miss_a, i_miss_a = compute_cache_stats(cache_a)
    d_miss_b, i_miss_b = compute_cache_stats(cache_b)

    print("=" * 105)
    print(f"MULTI-LOG BENCHMARK COMPARISON (Spike functional-simulation data only)")
    print("=" * 105)
    print(f"NOTE: These are functional-simulation stats (instruction counts, cache")
    print(f"hit/miss based on modeled cache geometry). There is no cycle-accurate")
    print(f"timing here -- Spike doesn't model pipeline stalls. Use gem5 or real")
    print(f"hardware if you need actual cycle/CPI numbers.")
    print("-" * 105)
    print(f"▶ TABLE 1: INSTRUCTION COUNT & CACHE MISS RATES")
    print(f"    | {'Metric':<38} | {'Run A (Base)':<16} | {'Run B (Target)':<16} | {'Delta Change':<17} |")
    print(f"    |{'-'*40}|{'-'*18}|{'-'*18}|{'-'*19}|")

    inst_delta = ((total_a - total_b) / total_a * 100) if total_a > 0 else 0
    print(f"    | {'Total Dynamic Instruction Count':<38} | {total_a:>16,} | {total_b:>16,} | {inst_delta:>15.2f}% |")

    if cache_a["has_cache_data"] and cache_b["has_cache_data"]:
        print(f"    | {'L1 Data Cache Miss Rate':<38} | {d_miss_a:>15.2f}% | {d_miss_b:>15.2f}% | {d_miss_a - d_miss_b:>14.2f}% |")
        print(f"    | {'L1 Instruction Cache Miss Rate':<38} | {i_miss_a:>15.2f}% | {i_miss_b:>15.2f}% | {i_miss_a - i_miss_b:>14.2f}% |")
    else:
        print(f"    | {'Cache Subsystem Summary Data':<38} | {'Missing Flags':>16} | {'Missing Flags':>16} | {'-':>17} |")
    print("=" * 105)

if __name__ == "__main__":
    if len(sys.argv) < 5:
        print("Usage: python parse_hist.py <histA> <cacheA> <histB> <cacheB>")
        sys.exit(0)
    execute_analysis_matrix(sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4])