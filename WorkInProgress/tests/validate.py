"""Validação local em Python; não é compilação COBOL nem execução z/OS."""
from pathlib import Path
import re
from bisect import bisect_left
root = Path(__file__).resolve().parents[1]
programs = {}
for path in sorted((root / 'cobol').glob('*.cbl')):
    raw = path.read_bytes()
    raw.decode('ascii')
    lines = raw.splitlines()
    assert all(len(line) <= 72 for line in lines), path
    assert all(not line or line.startswith(b'       ') for line in lines), path
    assert b'\t' not in raw
    assert len(path.stem) <= 8
    assert f'PROGRAM-ID. {path.stem}.'.encode() in raw
    programs[path.stem] = raw
assert len(programs) == 14
for path in (root / 'jcl').glob('*.jcl'):
    raw = path.read_bytes()
    raw.decode('ascii')
    assert all(len(line) <= 72 for line in raw.splitlines()), path
    for name in re.findall(rb'EXEC PGM=(\w+)', raw):
        assert name.decode() in programs, (path, name)
    for name in re.findall(rb'COBOL\((\w+)\)', raw):
        assert name.decode() in programs, (path, name)
# Independent expected-value models, not execution of source.
assert [sum(i+j+3 for j in range(1,5))/4 for i in range(1,4)] == [6.5,7.5,8.5]
assert 2*1000+3*100+12 == 2312
assert sum(2300+k for k in range(1,13)) == 27678
a = [(30,'TECLADO'),(10,'MONITOR'),(50,'MOUSE'),(20,'CABO USB'),(40,'SSD')]
for i in range(len(a)-1):
    for j in range(len(a)-1-i):
        if a[j][0] > a[j+1][0]:
            a[j],a[j+1]=a[j+1],a[j]
assert a == [(10,'MONITOR'),(20,'CABO USB'),(30,'TECLADO'),(40,'SSD'),(50,'MOUSE')]
data=list(range(1,100001))
queries=[1,50000,100000,100001]*250
hits=0
for key in queries:
    i=bisect_left(data,key)
    hits+=int(i<len(data) and data[i]==key)
assert (hits,len(queries)-hits)==(750,250)
assert sum([1,50000,100000,100000])*250==62500250
assert len(f'{100000:06d}'+f'{"CLIENTE":20}'+' '*14)==40
print('OK: 14 fontes, JCLs, formato fixo, modelos de matriz/ordenacao/busca.')
