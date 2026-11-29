#!/usr/bin/env python3
import csv,pathlib
root=pathlib.Path(__file__).parent
p=root/'timing/timing_summary.csv'
rows=list(csv.DictReader(p.open()))
data={(r['mesh'],r['numbering'],r['kernel']):r for r in rows}
kernels=['Scalar','M6.4d','SU2L','SU4L','SU2A','SU4A']
out=[]
for mesh,num in [('MotorBike','original'),('MotorBike','rcm'),('AHBody','original'),('AHBody','rcm'),('Cavity3d','original'),('Cavity3d','rcm')]:
    m6=float(data[(mesh,num,'M6.4d')]['median_ms'])
    scalar=float(data[(mesh,num,'Scalar')]['median_ms'])
    faces=int(data[(mesh,num,'Scalar')]['internal_faces'])
    rec={'mesh':mesh,'numbering':num,'internal_faces':faces}
    for k in kernels:
        r=data[(mesh,num,k)]
        rec[f'{k}_median_ms']=float(r['median_ms'])
        rec[f'{k}_sd_ms']=float(r['sd_ms'])
        rec[f'{k}_min_ms']=float(r['min_ms'])
        rec[f'{k}_max_ms']=float(r['max_ms'])
        rec[f'{k}_mad_ms']=float(r['mad_ms'])
        rec[f'{k}_cv_percent']=float(r['cv_percent'])
        rec[f'{k}_ns_per_face']=float(r['median_ns_per_internal_face'])
        rec[f'{k}_speedup_vs_scalar']=scalar/float(r['median_ms'])
        rec[f'{k}_speedup_vs_m6']=m6/float(r['median_ms'])
    out.append(rec)
with (root/'timing/timing_comparison.csv').open('w',newline='') as f:
    w=csv.DictWriter(f,fieldnames=list(out[0]));w.writeheader();w.writerows(out)

statpath=root/'static/static_mesh_estimates.csv'
stats={(r['mesh'],r['numbering'],r['kernel']):r for r in csv.DictReader(statpath.open())}
with (root/'timing/timing_static_comparison.csv').open('w',newline='') as f:
    fields=['mesh','numbering','kernel','median_ms','sd_ms','speedup_vs_m6','speedup_vs_scalar','ns_per_internal_face','estimated_scatter_instructions_per_face','estimated_scatter_branches_per_face','full_unroll_coverage','internal_faces']
    w=csv.DictWriter(f,fieldnames=fields);w.writeheader()
    for rec in out:
        for k in kernels:
            sr=stats[(rec['mesh'],rec['numbering'],'M6.4d' if k=='Scalar' else k)]
            w.writerow({'mesh':rec['mesh'],'numbering':rec['numbering'],'kernel':k,
                'median_ms':rec[f'{k}_median_ms'],'sd_ms':rec[f'{k}_sd_ms'],
                'speedup_vs_m6':rec[f'{k}_speedup_vs_m6'],
                'speedup_vs_scalar':rec[f'{k}_speedup_vs_scalar'],
                'ns_per_internal_face':rec[f'{k}_ns_per_face'],
                'estimated_scatter_instructions_per_face':sr['instructions_per_face'],
                'estimated_scatter_branches_per_face':sr['branches_per_face'],
                'full_unroll_coverage':sr['full_unroll_coverage'],
                'internal_faces':rec['internal_faces']})

print('mesh/numbering | Scalar | M6 | SU2L | SU4L | SU2A | SU4A | SU2A/M6 | SU4A/M6')
for rec in out:
    print(f"{rec['mesh']} {rec['numbering']} | "+' | '.join(f"{rec[k+'_median_ms']:.4f} ± {rec[k+'_sd_ms']:.4f}" for k in kernels)+f" | {rec['SU2A_speedup_vs_m6']:.4f} | {rec['SU4A_speedup_vs_m6']:.4f}")
