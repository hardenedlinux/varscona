TOP := .
OBJ := $(TOP)/obj
SRC := $(TOP)/src
INC := $(TOP)/inc
MAKE := make
CC := g++
V := @
LDPATH := -L$(OBJ)
DBD_FLAGS := -D VARSCONA_DBD_MYSQL
LIBNAME := libvarscona.so
PACKAGE_NAME := varscona
ifeq ($(RELEASE), 1)
O_LEV := 3
DSYM :=
DBG :=
else
O_LEV := g
DSYM := -g
DBG := -DSYMEFS_DEBUG
endif

CFLAGS := -O$(O_LEV) $(DSYM) -I$(INC) -std=c++20 -MD -Wall -Wno-unused -Werror -Wextra \
	-Wno-int-to-pointer-cast -Wno-pointer-arith -fsanitize=address \
	-fdiagnostics-color=always -Wno-strict-aliasing -Wno-unused-parameter -Wno-format-security -Wno-stringop-overread \
	$(DBG) -Wno-pragmas -fPIC
LDFLAGS := $(LDPATH) -fsanitize=address -pthread -shared -Wl,--as-needed

-include $(SRC)/Makefile.mk

lib-framework := $(libname-ofile)

all:
	$(V)$(MAKE) $(LIBNAME)
	@echo "libvarscona.so build successfully!"

$(LIBNAME): $(lib-framework)
	@echo + generate $(LIBNAME)
	$(V)mkdir -p $(@D)
	$(V)$(CC) $(LDFLAGS) -o $@ $<

.PHONY: clean

clean:
	@echo "Cleaning..."
	$(V)-rm -fr $(OBJ) $(LIBNAME)
