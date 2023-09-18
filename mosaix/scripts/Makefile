#/*******************************************************************************
#**  MOSAIX                                                                     *
#**  Copyright (C) 2023 MOSAIX design team, CERN                                *
#**  www.cern.ch/mosaix                                                         *
#**                                                                             *
#**  This IP block is free for HEP experiments and other scientific research    *
#**  purposes. Commercial exploitation of a chip containing the IP is not       *
#**  permitted.  You can not redistribute the IP without written permission     *
#**  from the authors. Any modifications of the IP have to be communicated back *
#**  to the authors. The use of the IP should be acknowledged in publications,  *
#**  public presentations, user manual, and other documents.                    *
#**                                                                             *
#**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
#**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
#**  FOR A PARTICULAR PURPOSE.                                                  *
#**                                                                             *
#**                                                                             *
#**  History:                                                                   *
#**  2023/09/12 Pedro Leitao    : Created                                       *
#**                                                                             *
#********************************************************************************/

# Generation of test stimuli
#if not os.path.isfile("vrf/verilog/physics_data_test.stimuli"):
#    subprocess.run(
#        ["python", "scripts/pixel_hit_generator.py", "vrf/verilog/pixel_hits.txt"], check=True
#        )
#    subprocess.run(
#        ["python", "scripts/pixel_hit_matrix_injection.py", "vrf/verilog/pixel_hits.txt",
#         "vrf/verilog/physics_data_test.stimuli"], check=True)
#    subprocess.run(
#        ["rm",  "vrf/verilog/pixel_hits.txt"], check=True
#        )

help: ## This help dialog.
	@IFS=$$'\n' ; \
	help_lines=(`fgrep -h "##" $(MAKEFILE_LIST) | fgrep -v fgrep | sed -e 's/\\$$//' | sed -e 's/##/:/'`); \
	printf "%-30s %s\n" "target" "help" ; \
	printf "%-30s %s\n" "------" "----" ; \
	for help_line in $${help_lines[@]}; do \
		IFS=$$':' ; \
		help_split=($$help_line) ; \
		help_command=`echo $${help_split[0]} | sed -e 's/^ *//' -e 's/ *$$//'` ; \
		help_info=`echo $${help_split[2]} | sed -e 's/^ *//' -e 's/ *$$//'` ; \
		printf '\033[36m'; \
		printf "%-30s %s" $$help_command ; \
		printf '\033[0m'; \
		printf "%s\n" $$help_info; \
	done

# Periphery pin placement; used in initial floorplaning trials
../config/periphery/impl/config/pin_placement.tcl: ##     Periphery pin placement; used in initial floorplaning trials
	mkdir -p ../config/periphery/impl/config
	python periphery_pin_locations.py ../config/periphery/impl/config/pin_placement.tcl

../config/periphery/impl-tmr/config/pin_placement.tcl: ## Periphery pin placement; used in initial floorplaning trials
	mkdir -p ../config/periphery/impl-tmr/config
	python periphery_pin_locations.py ../config/periphery/impl-tmr/config/pin_placement.tcl
