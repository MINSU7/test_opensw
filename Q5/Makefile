PROJ=$(shell pwd)
SRC_DIR=$(PROJ)/src
OBJ_DIR=$(PROJ)/obj
LIB_DIR=$(PROJ)/lib
INC_DIR=$(PROJ)/include

CC=gcc
AR=ar

SRCS=$(wildcard $(SRC_DIR)/*.c)
OBJS=$(subst $(SRC_DIR),$(OBJ_DIR),$(SRCS:.c=.o))

.PHONY: all clean

all: $(LIB_DIR)/libmylib2.a

$(LIB_DIR)/libmylib2.a: $(OBJS)
	$(AR) rv $@ $^

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) -c $< -o $@ -I$(INC_DIR)

clean:
	rm -rf $(OBJ_DIR)/* $(LIB_DIR)/*