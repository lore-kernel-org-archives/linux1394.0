Message-ID: <46422CF3.9070101@s5r6.in-berlin.de>
Date: Wed, 09 May 2007 22:20:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 10/10] Provide module aliase for backwards compatibility.
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<11785844252147-git-send-email-krh@redhat.com>
	<11785844253359-git-send-email-krh@redhat.com>
	<1178584426258-git-send-email-krh@redhat.com>
	<11785844273627-git-send-email-krh@redhat.com>
	<1178584427321-git-send-email-krh@redhat.com>
	<11785844281912-git-send-email-krh@redhat.com>
	<11785844292389-git-send-email-krh@redhat.com>
	<11785844291987-git-send-email-krh@redhat.com>
In-Reply-To: <11785844291987-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, Olaf Hering <olh@suse.de>

Kristian Høgsberg wrote:
> This lets existing mkinitrd scripts pick up the new storage and ohci
> drivers without any changes.

Are you sure?

As a test, I modified Gentoo's mkinitrd which starts like this:

#!/bin/bash

# mkinitrd
#
# Written by Erik Troan <ewt@redhat.com>
#
# Contributors:
#	Elliot Lee <sopwith@cuc.edu>
#	Miguel de Icaza <miguel@nuclecu.unam.mx>
#	Christian 'Dr. Disk' Hechelmann <drdisk@ds9.au.s.shuttle.de>
#	Michael K. Johnson <johnsonm@redhat.com>
#	Pierre Habraken <Pierre.Habraken@ujf-grenoble.fr>
#	Jakub Jelinek <jakub@redhat.com>
#	Carlo Arenas Belon (carenas@chasqui.lared.net.pe>
#	Keith Owens <kaos@ocs.com.au>
#	Bernhard Rosenkraenzer <bero@redhat.com>
#	Matt Wilson <msw@redhat.com>
#       Trond Eivind Glomsrød <teg@redhat.com>
#       Jeremy Katz <katzj@redhat.com>
#       Preston Brown <pbrown@redhat.com>
#	Bill Nottingham <notting@redhat.com>
#       Guillaume Cottenceau <gc@mandrakesoft.com>


PATH=/sbin:/usr/sbin:$PATH
export PATH

VERSION=3.5.7

[...]

I modified it to do either

findmodule sbp2
exit

or

findmodule ohci1394
exit

after function declarations and commandline parameter parsing.
findmodule sbp2 fails with
No module ieee1394 found for kernel 2.6.21.1, aborting.
findmodule ohci1394 fails with
No module ohci1394 found for kernel 2.6.21.1, aborting.


# modinfo fw-core fw-ohci fw-sbp2

filename:       /lib/modules/2.6.21.1/kernel/drivers/firewire/fw-core.ko
author:         Kristian Hoegsberg <krh@bitplanet.net>
description:    Core IEEE1394 transaction logic
license:        GPL
vermagic:       2.6.21.1 SMP preempt mod_unload CORE2 4KSTACKS
depends:        crc-itu-t

filename:       /lib/modules/2.6.21.1/kernel/drivers/firewire/fw-ohci.ko
author:         Kristian Hoegsberg <krh@bitplanet.net>
description:    Driver for PCI OHCI IEEE1394 controllers
license:        GPL
alias:          ohci1394
vermagic:       2.6.21.1 SMP preempt mod_unload CORE2 4KSTACKS
depends:        fw-core
alias:          pci:v*d*sv*sd*bc0Csc00i10*

filename:       /lib/modules/2.6.21.1/kernel/drivers/firewire/fw-sbp2.ko
author:         Kristian Hoegsberg <krh@bitplanet.net>
description:    SCSI over IEEE1394
license:        GPL
alias:          sbp2
vermagic:       2.6.21.1 SMP preempt mod_unload CORE2 4KSTACKS
depends:        fw-core
alias:          ieee1394:ven*mo*sp0000609Ever00010483*


Adding an ieee1394 alias to fw-core does not help.
(Maybe that mkinitrd is buggy.)
-- 
Stefan Richter
-=====-=-=== -=-= -=--=
http://arcgraph.de/sr/



