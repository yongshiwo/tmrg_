%.svg : %.d2
	d2 --sketch --theme=5 $< $@

all: $(addsuffix .svg, $(basename $(wildcard *.d2)))

clean:
	rm *.svg

