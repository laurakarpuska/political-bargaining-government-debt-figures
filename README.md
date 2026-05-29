# Political Bargaining and Government Debt  
Figure Replication Files

This folder contains the MATLAB code used to generate the figures reported in the paper:

```
Karpuska, Laura and Xiaohan Wang
"Political Bargaining and Government Debt"
```

All scripts are self-contained and can be executed independently.

## Requirements

- MATLAB (tested on recent versions)
    
- No external toolboxes are required.
    

## Files

1. plots_alpha_gamma_theta_regions.m
    
    Generates the equilibrium-region diagrams showing:
    
    - Slack region
        
    - Intermediate region
        
    - Binding region
        
    
    across values of:
    
    - private-allocation protection (alpha)
        
    - public-good protection (gamma)
        
    - preference parameter (theta)
        
    
    Output:
    
    - regions_alpha_theta_combined.png
        
2. plot_b.m
    
    Computes equilibrium debt in the binding branch using numerical grid search.
    
    Generates debt schedules as private-allocation protection (alpha) varies,  
    for different values of:
    
    - theta
        
    - gamma
        
    
    Output:
    
    - binding_branch_debt_alpha_lines.png
        
3. plots_c_g_ratio.m
    
    Generates the spending-composition figure.
    
    Reports the ratio:
    
    ```
    g1 / cA,1
    ```
    
    as a function of alpha under asymmetric protection.
    
    Output:
    
    - composition_ratio_alpha_combined.png
        
4. final_plots_share_direct_pa_areaplot.m
    
    Generates the amplification-region figure comparing:
    
    - Direct feasibility
        
    - Power alternation benchmark
        
    
    and identifies parameter regions where direct feasibility  
    produces higher debt than the power-alternation benchmark.
    
    Output:
    
    - Direct feasibility amplification regions figure
        

## Execution

Run each script directly from MATLAB:

```
>> plots_alpha_gamma_theta_regions
>> plot_b
>> plots_c_g_ratio
>> final_plots_share_direct_pa_areaplot
```

Each script exports its corresponding figure automatically.

## Parameter Choices

Parameter values are defined at the beginning of each script and can be modified  
to reproduce alternative calibrations used in robustness exercises.

## Replication Notes

The scripts are intended exclusively for figure generation and illustration of  
the analytical results developed in the paper. Numerical results are generated  
directly from the equilibrium conditions and closed-form expressions reported in  
the manuscript.

## Authors

Laura Karpuska  
University of Rochester  
Insper Institute of Education and Research

Xiaohan Wang  
Shanghai University of Finance and Economics