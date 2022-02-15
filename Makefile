##
## EPITECH PROJECT, 2022
## Epitech [WSL: Ubuntu]
## File description:
## Makefile
##

SRC     =	test.asm

SRC2		=	printf.asm

NAME = executable

NAME2 = printf

$(NAME):	
			nasm -f elf64 $(SRC)
			ld -g -o $(NAME) *.o

$(NAME2):	
			nasm -f elf64 $(SRC2)
			ld -g -o $(NAME2) *.o


all:    $(NAME)

exe:	$(NAME2)

clean:
	rm -f *.o

fclean: clean
	rm -f $(NAME)


re:		fclean all

.PHONY: all clean fclean re