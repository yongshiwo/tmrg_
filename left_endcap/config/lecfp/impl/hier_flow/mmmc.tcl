# Create RC corners (rc_*)
create_rc_corner -name TYP     -temperature 27  -qrc_tech $qrcTechFile_typ
create_rc_corner -name RCBEST  -temperature -40 -qrc_tech $qrcTechFile_rcbest
create_rc_corner -name RCWORST -temperature 125 -qrc_tech $qrcTechFile_rcworst
create_rc_corner -name CBEST   -temperature -40 -qrc_tech $qrcTechFile_cbest
create_rc_corner -name CWORST  -temperature 125 -qrc_tech $qrcTechFile_cworst

# Create library sets (libs_*)
create_library_set -name LIB_TYP   -timing $lib_min
create_library_set -name LIB_MIN   -timing $lib_typ
create_library_set -name LIB_MAX   -timing $lib_max
create_library_set -name LIB_SKEW1 -timing $lib_skew1
create_library_set -name LIB_SKEW2 -timing $lib_skew2

# Create timing condition
create_timing_condition -name OC_TYP   -library_sets LIB_TYP
create_timing_condition -name OC_MIN   -library_sets LIB_MIN
create_timing_condition -name OC_MAX   -library_sets LIB_MAX
create_timing_condition -name OC_SKEW1 -library_sets LIB_SKEW1
create_timing_condition -name OC_SKEW2 -library_sets LIB_SKEW2

create_constraint_mode -name SDC -sdc_files ../hier_flow/constraints.sdc

create_delay_corner -name DELAY_TYP           -timing_condition OC_TYP   -rc_corner TYP
create_delay_corner -name DELAY_MIN_RCBEST    -timing_condition OC_MIN   -rc_corner RCBEST
create_delay_corner -name DELAY_MIN_CBEST     -timing_condition OC_MIN   -rc_corner CBEST
create_delay_corner -name DELAY_MAX_RCWORST   -timing_condition OC_MAX   -rc_corner RCWORST
create_delay_corner -name DELAY_MAX_CWORST    -timing_condition OC_MAX   -rc_corner CWORST
create_delay_corner -name DELAY_SKEW2_RCBEST  -timing_condition OC_SKEW2 -rc_corner RCBEST
create_delay_corner -name DELAY_SKEW2_CBEST   -timing_condition OC_SKEW2 -rc_corner CBEST
create_delay_corner -name DELAY_SKEW1_RCWORST -timing_condition OC_SKEW1 -rc_corner RCWORST
create_delay_corner -name DELAY_SKEW1_CWORST  -timing_condition OC_SKEW1 -rc_corner CWORST

# Analysis views for hold - Following recommendations in `Timing_Signof_Guide.pdf`
create_analysis_view -name AV_TYP_hold           -constraint_mode SDC -delay_corner DELAY_TYP
create_analysis_view -name AV_MIN_RCBEST_hold    -constraint_mode SDC -delay_corner DELAY_MIN_RCBEST
create_analysis_view -name AV_MIN_CBEST_hold     -constraint_mode SDC -delay_corner DELAY_MIN_CBEST
create_analysis_view -name AV_MAX_RCWORST_hold   -constraint_mode SDC -delay_corner DELAY_MAX_RCWORST
create_analysis_view -name AV_MAX_CWORST_hold    -constraint_mode SDC -delay_corner DELAY_MAX_CWORST
create_analysis_view -name AV_SKEW2_RCBEST_hold  -constraint_mode SDC -delay_corner DELAY_SKEW2_RCBEST
create_analysis_view -name AV_SKEW2_CBEST_hold   -constraint_mode SDC -delay_corner DELAY_SKEW2_CBEST
create_analysis_view -name AV_SKEW1_RCWORST_hold -constraint_mode SDC -delay_corner DELAY_SKEW1_RCWORST
create_analysis_view -name AV_SKEW1_CWORST_hold  -constraint_mode SDC -delay_corner DELAY_SKEW1_CWORST

# Analysis views for setup - Following recommendations in `Timing_Signof_Guide.pdf`
create_analysis_view -name AV_MAX_RCWORST_setup   -constraint_mode SDC -delay_corner DELAY_MAX_RCWORST
create_analysis_view -name AV_MAX_CWORST_setup    -constraint_mode SDC -delay_corner DELAY_MAX_CWORST
create_analysis_view -name AV_SKEW2_RCBEST_setup  -constraint_mode SDC -delay_corner DELAY_SKEW2_RCBEST
create_analysis_view -name AV_SKEW2_CBEST_setup   -constraint_mode SDC -delay_corner DELAY_SKEW2_CBEST

# Although some corners are the same between setup and hold, they are named differently because of different timing_derate config
set_analysis_view -setup {AV_MAX_RCWORST_setup  AV_SKEW2_CBEST_setup } \
                  -hold  {AV_MIN_CBEST_hold  AV_SKEW2_CBEST_hold  AV_SKEW1_CWORST_hold}
