VERILATOR_FLAGS = \
									--binary \
									--timing \
									--trace-fst \
									--Wall \
									-Wno-fatal

TARGET = obj_dir/V$(HDL_TOP)

.PHONY: clean all run 

all: clean run

$(TARGET):
	verilator $(VERILATOR_FLAGS) -f $(SOURCE_LIST) \
		--top-module $(HDL_TOP) | tee compile.log 

run: $(TARGET)
	./$(TARGET) | tee SimulationOutput.log

clean:
	rm -rf ./obj_dir
	rm -rf ./*.fst
