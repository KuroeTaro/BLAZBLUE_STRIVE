
import re, sys, json

PATH = r"rollback_log/rollback_debug_L.txt"

def block(s, start):
    # s[start] should be '{'
    depth = 0
    i = start
    while i < len(s):
        c = s[i]
        if c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
            if depth == 0:
                return s[start:i+1], i+1
        i += 1
    return s[start:], len(s)

KEY = re.compile(r'([A-Za-z_]+_table)=\{')

def table_counts(line):
    out = {}
    for m in KEY.finditer(line):
        name = m.group(1)
        blk, _ = block(line, m.end()-1)
        # count top-level numeric entries
        cnt = 0
        depth = 0
        i = 0
        while i < len(blk):
            c = blk[i]
            if c == '{':
                depth += 1
            elif c == '}':
                depth -= 1
            elif depth == 1 and c.isdigit():
                j = i
                while j < len(blk) and blk[j].isdigit():
                    j += 1
                if j < len(blk) and blk[j] == '=' and j+1 < len(blk) and blk[j+1] == '{':
                    cnt += 1
                i = j
                continue
            i += 1
        out[name] = cnt
    return out

with open(PATH, 'r', encoding='utf-8', errors='replace') as f:
    for n in range(3):
        line = f.readline()
        fr, rest = line.split('\t', 1)
        print("frame", fr, table_counts(rest))
