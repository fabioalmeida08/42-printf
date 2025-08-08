/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_printf.h                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: fabialme <fabialme@student.42sp.org.br>    +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/07/28 16:45:40 by fabialme          #+#    #+#             */
/*   Updated: 2025/07/30 18:54:03 by fabialme         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#ifndef FT_PRINTF_H
# define FT_PRINTF_H

# include <stdarg.h>
# include "./libft/libft.h"

# define HEX_BASE "0123456789abcdef"
# define HEX_BASE_UPPER "0123456789ABCDEF"

int	ft_printf(const char *format, ...);
int	char_handler(va_list args, int fd);
int	str_handler(va_list args, int fd);
int	nbr_handler(va_list args, int fd);
int	hex_handler(va_list args, int fd, char specifier);
int	unbr_handler(va_list args, int fd);
int	ptr_handler(va_list args, int fd);
#endif // !PRINTF_H
