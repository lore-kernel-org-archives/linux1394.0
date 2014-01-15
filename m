MIME-Version: 1.0
Date: Wed, 15 Jan 2014 12:05:43 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: race condition when setting config ROM
Message-ID: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

I probably discovered a race condition when setting a new config ROM in 
ohci.c.

Imagine that ohci_set_config_rom() is called and OHCI1394_ConfigROMmap 
is written. Then, a bus reset is scheduled and ohci_set_config_rom() 
exits.
The bus reset is not done immediately but scheduled after short delay 
(which may be further delayed in br_work()).

Then, a next call to ohci_set_config_rom() is made, probably due to 
loading a driver like firewire_net. This second call reuses the DMA 
buffer of the previous ohci_set_config_rom() call and more or less just 
calls

copy_config_rom(ohci->next_config_rom, config_rom, length);

in line 2523 of ohci.c .

If a bus reset occurs (either our scheduled one or just due to another 
firewire participant) during copy_config_rom() or right after 
copy_config_rom() and _before_

ohci->next_config_rom[0] = 0;

then the registers OHCI1394_BusOptions and OHCI1394_ConfigROMhdr will be 
loaded with the wrong endianess.

So at least between the bus reset and the end of bus_reset_work() the 
config ROM seem to be in a wrong state.

Unfortunately I've already seen remote accesses to configRom[0] and 
configRom[2] where the endianess of both were wrong. I'm not sure if 
this race condition alone is responsible for that but it might be.

Regards,

Stephan



