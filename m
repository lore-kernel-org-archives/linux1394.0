From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <211731880.20031124202227@php-site.de>
Subject: Re: asynchronous read and notification
Message-ID: <1411.1069744313@www27.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 24 23:13:01 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Matthias, 
 
> Ok, but there is a new problem. In my opinion every IEEE1394 node has 
> an address space but the "ARM" functions are used for one controller. 
> How do I specify a address range for one Node? 
 
You have to search a free area. I usually start at 0x100000000000LL and then

call raw1394_arm_register(). If it fails, I increase the start address e.g.
by 4K 
and try again. I repeat this until it succeeds. 
 
int mode=RAW1394_ARM_WRITE|RAW1394_ARM_READ; 
raw1394_arm_register(handle, 0x100000000000LL, 1024, 0, 17, mode, mode, 
0); 
Then you should have an area mapped for reading and writing by other hosts. 
 
> Furthermore, I am a bit confused by the IEEE1394 standard because I 
> don't know where the external accessible address space is. Some papers 
> say it is at 0x3C+ IEEE1394address and some it is at 0x8000 + 
> IEEE1394address. 
> Assuming, I set the IEEE 1394 address in my firewire device to 0x10000000 
> (That's proved ;). So my device is sending packets to this address. Where 
> can I find this buffer? 
>  
> I though raw1394_arm_register handles this. 
>  
> example: 
> raw1394_arm_register(handle, 0x10000000 /*example IEEE1394 address*/, 
> 0x000000FF /* example buffer length */, mybuffer, ...) 
>  
> So,   I   tried   this  but  nothing  happens.  Actually,  I  used  an 
> arm_tag_handler to visualize all arm accesses. 
 
Should actually work. I guess you also didn't forget to wait fo the file
descriptor 
and to call raw1394_iterate_loop. 
 
Maybe I'll provide a simple test app in the near future. 
 
Bye 
Alex 
  

-- 
GMX Weihnachts-Special: Seychellen-Traumreise zu gewinnen!

Rentier entlaufen. Finden Sie Rudolph! Als Belohnung winken
tolle Preise. http://www.gmx.net/de/cgi/specialmail/

+++ GMX - die erste Adresse für Mail, Message, More! +++




