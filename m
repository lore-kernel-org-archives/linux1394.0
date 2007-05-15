Message-ID: <46496E7E.40901@joow.be>
Date: Tue, 15 May 2007 10:25:34 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] edirol fa-101 on debian (own kernel)
References: <20070515001823.0a2ab3e4.nova@viator.si>
In-Reply-To: <20070515001823.0a2ab3e4.nova@viator.si>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?THVrYSBQcmluxI1pxI0gLyBOb3ZhIFZpYXRvcg==?= <nova@viator.si>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Luka Prinčič / Nova Viator wrote:
> 
> hi!
> 
> first of all, great respect for all the work done with freebob. makes
> my music and sound explorations on linux a better world. thank you
> all for this project.
> 
> i just got a brand new Edirol FA-101, with great excitement to use it
> on linux, as reported by freebob to be working well on
> freebob/ffado.. of course things didn't went working out of the box.
> so i wanted to ask some questions before i compile kernel, ffado
> sources, jack etc...
> 
> my system works with an echo audio indigo DJ card, +alsa, +jackd.
> jackd works also with my internal soundcard (not so good, but works)
> 
> i compiled my own kernel for my laptop thinkpad t60p from debian
> kernel source. it's a 2.6.18 with following: # grep IEEE1394
> /boot/config-`uname -r` CONFIG_IEEE1394=m #
> CONFIG_IEEE1394_VERBOSEDEBUG is not set # CONFIG_IEEE1394_OUI_DB is
> not set CONFIG_IEEE1394_EXTRA_CONFIG_ROMS=y 
> CONFIG_IEEE1394_CONFIG_ROM_IP1394=y # CONFIG_IEEE1394_EXPORT_FULL_API
> is not set CONFIG_IEEE1394_PCILYNX=m CONFIG_IEEE1394_OHCI1394=m 
> CONFIG_IEEE1394_VIDEO1394=m CONFIG_IEEE1394_SBP2=m #
> CONFIG_IEEE1394_SBP2_PHYS_DMA is not set CONFIG_IEEE1394_ETH1394=m 
> CONFIG_IEEE1394_DV1394=m CONFIG_IEEE1394_RAWIO=m
> 
> i'm using via-based pcmcia/pccard for firewire interface. when i
> insert the pccard, all is ok, syslog reports May 14 22:23:52 wonko
> kernel: ieee1394: Initialized config rom entry `ip1394' May 14
> 22:23:52 wonko kernel: ieee1394: Host added: ID:BUS[0-00:1023]
> GUID[00110600000043dc]
> 
> if i turn on fa-101 now, the system imediately freezes.
can you try removing dv1394? With 'removing' I mean deleting it from the 
/lib/modules/... directory.

dv1394 is know to freeze the system sometimes.

> 
> however if i unload all ieee1394 drivers (eth1394 and ohci1394 and
> ieee1394) and turn on the card the system doesn't freeze. if i then
> load ieee1394 and raw1394, chmod a+rw /dev/raw1394, all is ok but
> jackd -dfreebob sais:
> 
> $ jackd -R -dfreebob jackd 0.103.0 Copyright 2001-2005 Paul Davis and
> others. jackd comes with ABSOLUTELY NO WARRANTY This is free
> software, and you are welcome to redistribute it under certain
> conditions; see the file COPYING for details
> 
> JACK compiled with System V SHM support. loading driver .. Freebob
> using Firewire port 0, node -1 Ieee1394Service::initialize: Could not
> get 1394 handle: Invalid argument Is ieee1394 and raw1394 driver
> loaded? Fatal (devicemanager.cpp)[68] initialize: Could not
> initialize Ieee1349Service object Fatal (freebob.cpp)[69]
> freebob_new_handle: Could not initialize device manager FreeBoB ERR:
> FREEBOB: Error creating virtual device cannot load driver module
> freebob Segmentation fault
> 
> 
> the same is when i first load the ieee1394 and raw1394 and then turn
> the card on.
> 
> when unloading ohci1394 i get in syslog: ieee1394: Node removed:
> ID:BUS[0-00:1023]  GUID[00110600000043dc]
> 
> if i load ohci1394 again when the card is on, then it freezes, so i'm
> figuring the freeze problem has something to do with this module. is
> ohci1394 required for this setup to work?
ohci is essential.

> 
> any suggestions before i go compiling everything from latest and
> greatest sources?

Try removing DV1394 and see if it helps. I CC'ed the linux1394-devel 
list as this is more a 1394 problem than it is a freebob/ffado problem.

Greets,

Pieter



