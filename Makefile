NAME = libasm.a

EXEC_NAME = asem

SRC = $(wildcard *.s)

OBJ = $(SRC:.s=.o)

LINKER = gcc

CC = nasm

ASSEMBLER_FLAGS = -f elf64

LINKER_FLAGS = -static -nostdlib

%.o : %.s
	echo compiling $<
	$(CC) $< -o $@ $(ASSEMBLER_FLAGS)

$(EXEC_NAME): $(OBJ)
	$(LINKER) $(OBJ) -o $(EXEC_NAME) $(LINKER_FLAGS)

$(NAME): $(OBJ)
	ar r $(NAME) $(OBJ)

all: $(NAME)

exec: $(EXEC_NAME)

clean:
	@rm -rf $(OBJ) 
fclean: clean
	@rm -rf $(EXEC_NAME) $(NAME)
re: clean all 

.PHONY: clean fclean re
