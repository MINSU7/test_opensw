PROJ=$(shell pwd)
SRC_DIR=$(PROJ)/src
OBJ_DIR=$(PROJ)/obj
LIB_DIR=$(PROJ)/lib
INC_DIR=$(PROJ)/include
BIN_DIR=$(PROJ)/bin

Q5_DIR=$(PROJ)/Q5
Q5_INC=$(Q5_DIR)/include
Q5_LIB=$(Q5_DIR)/lib

CC=gcc
AR=ar

SRCS=$(filter-out $(SRC_DIR)/main.c, $(wildcard $(SRC_DIR)/*.c))
OBJS=$(subst $(SRC_DIR),$(OBJ_DIR),$(SRCS:.c=.o))

.PHONY: all clean q5

all: $(BIN_DIR)/myapp

$(BIN_DIR)/myapp: $(SRC_DIR)/main.c $(LIB_DIR)/libmylib.a $(Q5_LIB)/libmylib2.a
	$(CC) $< -static -I$(INC_DIR) -L$(Q5_LIB) -lmylib2 -L$(LIB_DIR) -lmylib -o $@

$(LIB_DIR)/libmylib.a: $(OBJS)
	$(AR) rv $@ $^

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) -c $< -o $@ -I$(INC_DIR) 

$(Q5_LIB)/libmylib2.a: 
	$(MAKE) -C $(Q5_DIR) all

clean: 
	rm -rf $(OBJ_DIR)/*.o $(BIN_DIR)/* $(LIB_DIR)/*
	$(MAKE) -C $(Q5_DIR) clean

