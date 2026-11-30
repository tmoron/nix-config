# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    card_pin.nix                                       :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: tomoron <tomoron@student.42angouleme.fr>   +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/11/30 17:38:10 by tomoron           #+#    #+#              #
#    Updated: 2026/11/30 17:40:45 by tomoron          ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

{ ... }:
{
  services.udev.extraRules = ''
    KERNEL=="card*", KERNELS=="0000:00:02.0", SUBSYSTEM=="drm", SUBSYSTEMS=="pci", SYMLINK+="dri/intel_card"
    KERNEL=="card*", KERNELS=="0000:01:00.0", SUBSYSTEM=="drm", SUBSYSTEMS=="pci", SYMLINK+="dri/nvidia_card"
  '';
}
