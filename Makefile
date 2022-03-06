##
## EPITECH PROJECT, 2022
## Epitech [WSL: Ubuntu]
## File description:
## Makefile
##

SRC     =	src/memcpy.asm	\
			src/memmove.asm	\
			src/memset.asm	\
			src/strcasecmp.asm	\
			src/strchr.asm	\
			src/strcmp.asm	\
			src/strcspn.asm	\
			src/strlen.asm	\
			src/strncmp.asm	\
			src/strpbrk.asm	\
			src/strrchr.asm	\
			src/strstr.asm

OBJ = ${SRC:.asm=.o}

%.o: %.asm
	nasm -f elf64 $<

NAME = libasm.so

$(NAME):	${OBJ}
		ld -fPIC -shared ${OBJ} -o ${NAME}

all:    $(NAME)

clean:
	rm -f ${OBJ}

fclean: clean
	rm -f $(NAME)


re:		fclean all

.PHONY: all clean fclean re