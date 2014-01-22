MIME-Version: 1.0
Date: Wed, 22 Jan 2014 13:17:41 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: race condition when setting config ROM
In-Reply-To: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
Message-ID: <cd6cc8c44b85335eb992d95b7f64b480@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

Right now I see no easy way to resolve this.

The only way I see is to change how the config ROM is updated.

The difficult part is the "split functionality" between set_config_rom() 
and bus_reset_work().

If we give up the functionality to access the config ROM via block 
requests, we can do the following:

Before setting OHCI1394_ConfigROMmap, we change the byte order of 
next_config_rom[0] and next_config_rom[2] (the next 
OHCI1394_ConfigROMhdr and OHCI1394_BusOptions).
The atomic config ROM update mechanism in ohci than loads 
OHCI1394_ConfigROMhdr and OHCI1394_BusOptions correctly.
To prevent block read request to config ROM we have to set the max_ROM 
field in OHCI1394_BusOptions to 0, so only quadlet access is allowed.

Right now this is the only "clean" solution I can imagine. The drawback 
to prevent block read request to config ROM is at least no 
deterioration; I've only seen quadlet accesses.

The advantage of this solution is a more clean code when setting the 
config ROM.

If this solution is acceptable here, I'll post a patch. So please write 
comments on how to proceed. :)

Regards,

Stephan



