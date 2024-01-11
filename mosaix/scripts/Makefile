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
../../periphery/config/periphery/tmr-impl/config/pin_placement.tcl: ## Periphery pin placement; used in initial floorplaning trials
	mkdir -p ../../periphery/config/periphery/tmr-impl/config
	python periphery_pin_locations.py ../../periphery/config/periphery/tmr-impl/config/pin_placement.tcl

../../periphery/vrf/verilog/physics_data_test.high.stimuli: ## Generate physics data stimuli
	mkdir -p ../../periphery/vrf/verilog
	python pixel_hit_generator.py pixel_hit.high high
	python pixel_hit_matrix_injection.py pixel_hit.high ../../periphery/vrf/verilog/physics_data_test.high.stimuli
	rm pixel_hit.high

../../periphery/vrf/verilog/physics_data_test.medium.stimuli: ## Generate physics data stimuli
	mkdir -p ../../periphery/vrf/verilog
	python pixel_hit_generator.py pixel_hit.medium medium
	python pixel_hit_matrix_injection.py pixel_hit.medium ../../periphery/vrf/verilog/physics_data_test.medium.stimuli
	rm pixel_hit.medium

../../periphery/vrf/verilog/physics_data_test.low.stimuli: ## Generate physics data stimuli
	mkdir -p ../../periphery/vrf/verilog
	python pixel_hit_generator.py pixel_hit.low low
	python pixel_hit_matrix_injection.py pixel_hit.low ../../periphery/vrf/verilog/physics_data_test.low.stimuli
	rm pixel_hit.low
