Message-ID: <3DC47A9D.2080105@goingware.com>
From: "Michael D. Crawford" <crawford@goingware.com>
MIME-Version: 1.0
Subject: Can't enable PCILynx in kernel config
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  2 17:39:26 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I just got the debian version of the linux kernel 2.4.19 sources, I think it is 
debian's 2.4.19-4.  I also applied the debian powerpc kernel patch.  I'm using a 
Mac 8500 with a G4 CPU upgrade card from PowerLogix.

When I configure the kernel, the option to select the PCILynx driver is 
disabled.  If I use "make xconfig", the option is there but is dimmed and there 
are no buttons for it.  If I use "make menu config" I can go to the option but 
selecting it doesn't do anything.

What do I need to do to enable PCILynx in my kernel?

Note that I'm aware that some think there might be problems with it, that's OK 
I'd like to test it anyway, maybe fix it if there are problems.

Just today I got an Elan Digital Systems P111 Cardbus to PCI adapter:

http://www.elan-digital-systems.co.uk/adapter/p111.php

I want to use it with my Newer Technology FireWire 2 Go PCILynx cardbus card.

As part of the process I need to enable PCMCIA support on my Mac.  It didn't 
have it before because it's a desktop model.  I thought it would be best if I 
recompiled both the kernel and pcmcia-cs.

In the short term I want to use my PCILynx card under the Mac OS with Apple's 
FireBug firewire protocol analyzer.  In the long term I want to write a protocol 
analyzer for linux.  What I'm trying to do right now is determine whether my 
adapter works on my Mac at all - I haven't been able to get it to show up under 
the Mac OS I think because I can't convince the system software installer to 
install cardbus support because my Mac's not a powerbook.

The Elan adapter card has a TI 1211 PCMCIA bridge in it.

Best,

Mike
-- 
Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

      Tilting at Windmills for a Better Tomorrow.




