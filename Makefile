##
## EPITECH PROJECT, 2022
## Epitech [WSL: Ubuntu]
## File description:
## Makefile
##

SRC     =	src/strlen.asm

OBJ = ${SRC:.asm=.o}

%.o: %.asm
	nasm -f elf64 $<

NAME = libasm.so

$(NAME):	${OBJ}
		ld -fPIC -shared ${OBJ} -o ${NAME}

all:    $(NAME)

clean:
	rm -f *.o

fclean: clean
	rm -f $(NAME)


re:		fclean all

.PHONY: all clean fclean re