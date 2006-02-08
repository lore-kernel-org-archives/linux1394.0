Message-ID: <B24387D33D980A478A2BE113479D3D4644D393@SERVER-FILE-4>
From: Hanel Matthias <mhaenel@baumeroptronic.de>
Subject: RE: firewire driver development
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  8 05:40:01 2006
Content-Type: text/plain;
	charset="koi8-r"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: 'Rumjantsev Egor' <rumjantsev@papillon.ru>

Hello Egor,

> Please help me to solve some problems which appears in process of
> developing of driver for my hardware. Kernel version is 2.4.29 and
> hardware is ohci1394 compliance.
> In init_module i called hpsb_register_highlevel,
> ieee1394_register_chardev and hpsb_register_protocol functions. After
> that in /proc/bus/ieee1394/devices my device was associated  with my
> driver.  But i don't know how to communicate with my hardware. In
> add_host function i receive pointer to hpsb_host structure and i see
> that there are some nodes on the bus and their SelfId packets but i
> don't understand how to get Config ROM of this devices. And one more
> question is there ability to get Config ROM without making bus request ?
> Also i'll be very grateful  for  some  examples code of such  drivers.
> I write linux driver for the first time so sorry for my probably stupid
> question.

There is actually not need for writing a new kernel mode driver itself. 
Take a look at raw1394 and libraw1394. These are almost everywhere available
and they provide a user mode interface to the 1394 subsystem. There is a
good
documentation for libraw1394: http://www.linux1394.org/doc/libraw1394/

best regards
Matthias



