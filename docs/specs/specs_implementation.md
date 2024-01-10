# Specifications of implementation rules, constraints, conventions

## Simulation and analysis corners

### References

The specification of analog simulation corners was documented by Thanu in [https://gitlab.cern.ch/moss/moss_rtl/-/issues/56](https://gitlab.cern.ch/moss/moss_rtl/-/issues/56)

The information below was collected and discussed in [https://gitlab.cern.ch/mosaix/mosaix_rtl/-/issues/28](https://gitlab.cern.ch/mosaix/mosaix_rtl/-/issues/28)


### Analog simulation corners

These are the analog corners:

| Corner      | TYP       | FF_HV_LT | FF_HV_HT | FF_LV_LT | FF_LV_HT | FS_HV_LT | FS_HV_HT | FS_LV_LT | FS_LV_HT | SF_HV_LT | SF_HV_HT | SF_LV_LT | SF_LV_HT | SS_HV_LT | SS_HV_HT | SS_LV_LT | SS_LV_HT |
|-------------|-----------|----------|----------|----------|----------|----------|----------|----------|----------|----------|----------|----------|----------|----------|----------|----------|----------|
| cornerid    | 0         | 1        | 2        | 3        | 4        | 5        | 6        | 7        | 8        | 9        | 10       | 11       | 12       | 13       | 14       | 15       | 16       |
| Modelfile   | TOTAL_TYP | TOTAL_FF | TOTAL_FF | TOTAL_FF | TOTAL_FF | TOTAL_FS | TOTAL_FS | TOTAL_FS | TOTAL_FS | TOTAL_SF | TOTAL_SF | TOTAL_SF | TOTAL_SF | TOTAL_SS | TOTAL_SS | TOTAL_SS | TOTAL_SS |
| AVDD        | 1.2       | 1.32     | 1.32     | 1.08     | 1.08     | 1.32     | 1.32     | 1.08     | 1.08     | 1.32     | 1.32     | 1.08     | 1.08     | 1.32     | 1.32     | 1.08     | 1.08     |
| Temperature | 27        | -20      | 65       | -20      | 65       | -20      | 65       | -20      | 65       | -20      | 65       | -20      | 65       | -20      | 65       | -20      | 65       |



The documenting pdf is on cernbox: [https://cernbox.cern.ch/files/spaces/eos/project/m/moss-proto/02-TECHNOLOGY-KNOWLEDGE/Corners%20definition%20for%20analog%20simulations.pdf](https://cernbox.cern.ch/files/spaces/eos/project/m/moss-proto/02-TECHNOLOGY-KNOWLEDGE/Corners%20definition%20for%20analog%20simulations.pdf)
and in the repo:
```
[venv] lxmicp022.cern.ch_gaglieri > ls "../CERN_MIC_TJ65_COMMON/PDK/cad/Corners definition for analog simulations.pdf"
../CERN_MIC_TJ65_COMMON/PDK/cad/Corners definition for analog simulations.pdf@
```

The analog corners file  is in the repository:
```
[venv] lxmicp022.cern.ch_gaglieri > ls "../CERN_MIC_TJ65_COMMON/PDK/cad/Corners_pw0.sdb"
../CERN_MIC_TJ65_COMMON/PDK/cad/Corners_pw0.sdb@
```

NOTE: the analog corners file does not include explicitly the corners for PSUB at -1.2V.
There is a variable *vpwell* that is expected to be overridden in the analog testbenches.
The signoff of analog blocks shall include all tests repeated with PSUB at -1.2V in addition to the
default 0V value for the variable *vpwell*.


### Digital analysis corners

Below are the corners set for the characterization of the LLDFM library and the other custom cell libraries.
These are the same corners that shall be used for STA analysis, timing annotation and timing signoff with the digital tools.

| corner name | LPE corner | qrcTechFile | voltage (V) | temperature (C) | PSUB (V) |
|-------------|------------|---------|-------------|-------------| --- |
| TYP_1P2 | tt | typical | 1.2 | 27 | -1.2V |
| MAX_1P2 | ss | CWORST, RCWORST| 1.08 | 65 | -1.2V |
| MIN_1P2 | ff | CBEST, RCBEST | 1.32 | -20 | -1.2V |
| SKEW1_1P2 | ff | CWORST, RCWORST | 1.32 | 65 | -1.2V |
| SKEW2_1P2 | ss | CBEST, RCBEST | 1.08 | -20 | -1.2V |
| TYP_0P0 | tt | typical | 1.2 | 27 |  0.0 |
| MAX_0P0 | ss | CWORST, RCWORST| 1.08 | 65 |0.0 |
| MIN_0P0 | ff | CBEST, RCBEST | 1.32 | -20 |0.0 |
| SKEW1_0P0 | ff | CWORST, RCWORST | 1.32 | 65 |0.0 |
| SKEW2_0P0 | ss | CBEST, RCBEST | 1.08 | -20 |0.0 |


## Design For Manufacturability - DFM Rules

**PLACEHOLDER**
