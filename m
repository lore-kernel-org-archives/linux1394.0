Message-ID: <482E08F8.7050806@s5r6.in-berlin.de>
Date: Sat, 17 May 2008 00:21:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Read Configuration Rom
References: <200803041422.59490.jwilson@redhat.com>	<47CDAD6C.1060206@s5r6.in-berlin.de>	<001c01c8b762$d5475900$7fd60b00$@com>	<482DBEAF.4000106@s5r6.in-berlin.de>
	<002901c8b79c$aac3f7d0$004be770$@com>
In-Reply-To: <002901c8b79c$aac3f7d0$004be770$@com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> I still don't really get how I can read data from the rom. I know the
> address of the data I want to read.
> So eg, I want to read the 20 bytes starting from 0x224. But I don't really
> see how this can be done :-(

By 0x224 you mean at offset 0x224 relative to the beginning of the 
config ROM, right?

There are no fixed addresses in configuration ROM, except for the first 
six quadlets.

If you think you will get the desired value at offset 0x224, then either 
you or the device firmware author are mistaken about what configuration 
ROM is.  It is a tree-like data structure.  The items in its can have a 
few different types.  The type of a ROM element and to some extent the 
meaning of the element is marked up by the most significant byte of the 
element.

Have a look into the IEEE 1212 spec, or if you don't have this yet, into 
Don Anderson's FireWire System Architecture.  Maybe this ROM part which 
you are after is even a standard AV/C ROM entry which is explained in 
one of the AV/C specs.  (IEEE 1212 and Anderson's book don't cover AV/C 
specifics.)

Or quickly load the firewire stack instead of the ieee1394 stack, plug 
the device in, and post the file 
/sys/bus/firewire/devices/fw<your_device>/config_rom.  This file is an 
array of CPU-endian quadlets with the config ROM contents.  When I have 
the time and am extremely bored, I can decipher the contents for you and 
tell you how to use the drivers/ieee1394/csr1212.h API to access it.

(That said, you can read from fixed offsets by not using the ieee1394 
ROM cache but by issuing read transactions.  Note that devices don't 
necessarily support arbitrary block read request sizes in the config ROM 
area; but all are required to support quadlet read requests to the ROM.)
-- 
Stefan Richter
-=====-==--- -=-= =----
http://arcgraph.de/sr/



