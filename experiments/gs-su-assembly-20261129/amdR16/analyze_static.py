import csv, pathlib
base=pathlib.Path('experiments/gs-su-inner-20261129/amdR16/static')
out=pathlib.Path('experiments/gs-su-assembly-20261129/amdR16/static')
out.mkdir(parents=True,exist_ok=True)
# Prior L-path costs were reconstructed from their archived AMD disassembly.
old={}
with (base/'degree_path_costs.csv').open() as f:
    for r in csv.DictReader(f): old[(r['kernel'],int(r['owner_degree']))]=r

def su2(d):
    if d==0: return (4,2,2)
    k,r=divmod(d,2)
    ins=3+13*k+1+5*r
    branches=1+k+1
    taken=(1 if d<=1 else 0)+(max(k-1,0))+(1 if r==0 else 0)
    return ins,branches,taken

def su4(d):
    g,r=divmod(d,4)
    # limit=end-3; full body repeats while face < limit.
    # Afterward face-limit is 3,2,1,0 for remainders 0,1,2,3.
    offset=3-r
    dispatch_branches={0:3,1:3,2:2,3:1}[offset]
    dispatch_taken=1 if offset else 0
    ins=3+23*g+1+2*dispatch_branches+5*r
    branches=1+g+dispatch_branches
    taken=(1 if d<4 else 0)+max(g-1,0)+dispatch_taken
    return ins,branches,taken

with (out/'degree_instruction_counts.csv').open('w',newline='') as f:
    w=csv.writer(f);w.writerow(['owner_degree','kernel','scatter_instructions','branch_instructions','taken_branches'])
    for d in range(22):
        w.writerow([d,'M6.4d',8*d,d,max(d-1,0)])
        for k in ('SU2L','SU4L'):
            q=old[(k,d)]
            w.writerow([d,k,q['scatter_instructions_estimate'],q['scatter_branches'],q['taken_branches']])
        for k,fn in [('SU2A',su2),('SU4A',su4)]:
            w.writerow([d,k,*fn(d)])

with (base/'owner_degree_histogram.csv').open() as f: hist=list(csv.DictReader(f))
with (out/'static_mesh_estimates.csv').open('w',newline='') as f:
    fields=['mesh','numbering','cells','internal_faces','kernel','scatter_instructions_estimate','instructions_per_face','branch_instructions','branches_per_face','taken_branches','taken_branches_per_face','main_path_faces','main_path_coverage','full_unroll_faces','full_unroll_coverage']
    w=csv.DictWriter(f,fieldnames=fields);w.writeheader()
    by={}
    for r in hist:
        key=(r['mesh'],r['numbering'])
        if key not in by: by[key]=[]
        by[key].append(r)
    oldAgg={}
    with (base/'static_scatter_estimates.csv').open() as af:
        for ar in csv.DictReader(af): oldAgg[(ar['mesh'],ar['numbering'])]=ar
    for (mesh,num),rs in sorted(by.items()):
        total_faces=sum(int(r['degree'])*int(r['cells']) for r in rs)
        main_faces=sum(int(r['degree'])*int(r['main_path_cells']) for r in rs)
        cells=sum(int(r['cells']) for r in rs)
        for kernel in ('M6.4d','SU2L','SU4L','SU2A','SU4A'):
            ins=br=taken=0
            for r in rs:
                d=int(r['degree']); main=int(r['main_path_cells']); terminal=int(r['terminal_scalar_cells'])
                if kernel=='M6.4d':
                    a,b,t=8*d,d,max(d-1,0)
                    ins+=a*(main+terminal);br+=b*(main+terminal);taken+=t*(main+terminal)
                elif kernel in ('SU2L','SU4L'):
                    q=old[(kernel,d)];a=int(q['scatter_instructions_estimate']);b=int(q['scatter_branches']);t=int(q['taken_branches'])
                    # archived L estimates describe the optimized main path; terminal helper remains scalar.
                    ins+=a*main+8*d*terminal;br+=b*main+d*terminal;taken+=t*main+max(d-1,0)*terminal
                else:
                    fn=su2 if kernel=='SU2A' else su4
                    a,b,t=fn(d)
                    ins+=a*main+8*d*terminal;br+=b*main+d*terminal;taken+=t*main+max(d-1,0)*terminal
            if kernel=='SU2A':
                full_faces=sum(2*(int(r['degree'])//2)*int(r['main_path_cells']) for r in rs)
            elif kernel=='SU4A':
                full_faces=sum(4*(int(r['degree'])//4)*int(r['main_path_cells']) for r in rs)
            elif kernel in ('SU2L','SU4L'):
                full_faces=int(oldAgg[(mesh,num)][kernel+'_full_unroll_faces'])
            else: full_faces=0
            w.writerow(dict(mesh=mesh,numbering=num,cells=cells,internal_faces=total_faces,kernel=kernel,
                scatter_instructions_estimate=ins,instructions_per_face=ins/total_faces if total_faces else 0,
                branch_instructions=br,branches_per_face=br/total_faces if total_faces else 0,
                taken_branches=taken,taken_branches_per_face=taken/total_faces if total_faces else 0,
                main_path_faces=main_faces,main_path_coverage=main_faces/total_faces if total_faces else 0,
                full_unroll_faces=full_faces,full_unroll_coverage=full_faces/total_faces if total_faces else 0))
print(out)
