

rule get_hydrogen_curve:
    message:
        "Calculate the hydrogen production curve given inputs."
    params:
        config=lambda wildcards: config["scenarios"][wildcards.scenario],
        shape_override_config=lambda wildcards: config["scenarios"][wildcards.scenario].get("overrides", {}).get(wildcards.shape, {}),
    input:
        vres_curves="<vres_prod_dir>/{shape}/processed_curves_data_{demand_scenario}_{vres_scenario}.parquet",
        water_curve="<water_curve_dir>/water_curve_{shape}_{water_scenario}.csv",
        water_need=rules.get_shape_water_need.output[0],
    output:
        h2_curve="<results>/{shape}/h2_curve_{water_scenario}_{demand_scenario}_{vres_scenario}_{scenario}.parquet",
    log:
        "<logs_scenarios>/get_hydrogen_curve_{shape}_{water_scenario}_{demand_scenario}_{vres_scenario}_{scenario}.log",
    script:
        "../scripts/get_hydrogen_curve.py"
