LIBNAME_OBJ := $(OBJ)

libname-cfile := $(sort $(shell find $(SRC) -name *.cc))
libname-ofile := $(libname-cfile:.cc=.o)
libname-ofile := $(addprefix $(LIBNAME_OBJ)/,$(libname-ofile))
libname-hfile := $(shell find $(INC) -name *.hh)
libname-dfile := $(libname-ofile:.o=.d)

-include $(libname-dfile)

$(LIBNAME_OBJ)/%.o: %.cc
	@echo + cc $<
	$(V)mkdir -p $(@D)
	$(V)$(CC) $(CFLAGS) -c -o $@ $<
