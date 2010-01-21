From: <paul.chavent@fnac.net>
Message-ID: <18716909.207531264078670713.JavaMail.www@wsfrf1112>
Subject: Re: /dev/fw major not constant
MIME-Version: 1.0
Date: Thu, 21 Jan 2010 13:57:50 +0100 (CET)
Reply-To: paul.chavent@fnac.net
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Maybe mdev will suit you. I think it's a good idea to handle some
> things dynamically. I don't know if you need to, for the fw stack.

mdev don't create fw* devs. It seems to look in /sys/class for creating the devices. I'am not sure, but i don't find any firewire related stuf in it (but i have a /sys/bus/firewire/devices/fw*).

I will ask to the busybox list, and look in the kernel source for the class of these devices.

Thank you for your help Peter.





