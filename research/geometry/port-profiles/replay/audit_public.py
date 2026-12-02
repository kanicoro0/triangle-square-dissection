"""Check the public statements through the public import and fingerprint their Lean sources."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import re
import subprocess

here = Path(__file__).resolve().parent
root = here.parents[3]


def receipt(path, data, check):
    if check:
        if path.read_bytes() != data:
            raise ValueError(f'Public proof receipt differs: {path.relative_to(root)}')
    else:
        temp = path.with_suffix(path.suffix + '.part')
        temp.write_bytes(data)
        temp.replace(path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true', help='compare with the saved receipts')
    args = parser.parse_args()
    client = root/'research/proof/interior-connected/check.lean'
    run = subprocess.run(['lake','env','lean',str(client)], cwd=root,
                         stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if run.returncode:raise SystemExit(run.stdout)
    audit={}
    names = [f'PolygonDissection.{family}.{name}'
             for family in ('DissectionTheorem', 'InteriorConnectedTheorem')
             for name in ('normalized', 'arbitraryScale', 'equalArea')]
    names.append('PolygonDissection.InteriorScope.regularize_disconnected')
    for theorem in names:
        match=re.search(re.escape("'"+theorem+"' depends on axioms:")+r'\s*\[([^\]]*)\]',run.stdout)
        if not match:raise ValueError('missing axiom audit for '+theorem)
        axioms=sorted(a.strip() for a in match[1].split(','))
        if not set(axioms)<={'propext','Quot.sound','Classical.choice'}:raise ValueError(theorem)
        audit[theorem]=axioms
    pending=['PolygonDissection']
    hashes={}
    while pending:
        mod=pending.pop()
        path=mod.replace('.','/')+'.lean'
        if path in hashes:continue
        body=(root/path).read_bytes()
        hashes[path]=hashlib.sha256(body).hexdigest()
        for line in body.decode().splitlines():
            if line.startswith('import '):
                pending.extend(dep for dep in line.split()[1:] if re.fullmatch(r'PolygonDissection(?:\.\w+)+',dep))
    # The root digest is recorded separately, as in the simple-polygon receipt.
    root_hash = hashes.pop('PolygonDissection.lean')
    digest=hashlib.sha256()
    for path,sha in sorted(hashes.items()):
        digest.update((path+'\0'+sha+'\n').encode())
    checksums=''.join(f'{sha}  {path}\n' for path,sha in sorted(hashes.items()))
    inventory = here/'public-sources.sha256.gz'
    if args.check:
        if gzip.decompress(inventory.read_bytes()) != checksums.encode():
            raise ValueError(f'Public proof source inventory differs: {inventory.relative_to(root)}')
    else:
        receipt(inventory, gzip.compress(checksums.encode(), mtime=0), False)
    packages=json.loads((root/'lake-manifest.json').read_text())['packages']
    record={'import':'PolygonDissection','theorems':audit,'toolchain':(root/'lean-toolchain').read_text().strip(),
            'mathlib':next(p['rev'] for p in packages if p['name']=='mathlib'),
            'proof_source_files':len(hashes),'proof_sources_sha256':digest.hexdigest(),
            'public_root_sha256':root_hash}
    receipt(here/'public-proof.json', (json.dumps(record, indent=2)+'\n').encode(), args.check)
    print(run.stdout.strip())


if __name__=='__main__':main()
