# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: fabialme <fabialme@student.42sp.org.br>    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/07/30 18:41:32 by fabialme          #+#    #+#              #
#    Updated: 2025/07/30 18:49:29 by fabialme         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = libftprintf.a
AR = ar -rcs
RM = rm -f
CC = cc
CCFLAGS = -Wall -Wextra -Werror
INCLUDES = -I. -I$(LIBFT_PATH)
LIBFT_PATH = ./libft
LIBFT = $(LIBFT_PATH)/libft.a

SRC = ft_char_handler.c \
			ft_hex_handler.c \
			ft_nbr_handler.c \
			ft_ptr_handler.c \
			ft_str_handler.c \
			ft_unbr_handler.c \
			ft_printf.c \

OBJS := $(SRC:%.c=%.o)

%.o: %.c
	$(CC) $(CCFLAGS) $(INCLUDES) -c $< -o $@

all: $(NAME)

$(NAME): $(OBJS) $(LIBFT)
	cp $(LIBFT) $(NAME)
	$(AR) $(NAME) $(OBJS)

$(LIBFT):
	@$(MAKE) -s -C $(LIBFT_PATH)

clean: 
	$(RM) $(OBJS)
	@$(MAKE) -C $(LIBFT_PATH) clean

fclean: clean
	@$(RM) $(NAME)
	@$(MAKE) -C $(LIBFT_PATH) fclean

re: fclean all

.PHONY: all clean fclean re

