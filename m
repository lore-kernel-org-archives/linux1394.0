From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <461010823.20031125201316@php-site.de>
Subject: Re: asynchronous read and notification
Message-ID: <8580.1069830395@www18.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 25 23:07:04 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Matthias =?ISO-8859-1?Q?H=E4nel?= <matthias@php-site.de>

Hi Matthias, 
...  
> Thank you. I've found the address. 
> Your method is convenient, but the step should be a quatlet ;) 
 
Well, not necessarily. 
You have something like 48 bit virtual address space, so it doesn't matter
if you 
skip some address areas. E.g. on Mac OSX you have no influence and they 
use *very* large steps. And if you check every quadlet, you might end up
with 
very much calls if there are already several kilo-or megabyte mapped. 
 
> Do you know how raw1394_arm_register behaves if I reregister a new 
> buffer to the same address space? I assume it should unlink the old 
> one from the driver and the new one is now used for this space --> 
> buffer switching. 
 
What do you mean with "reregister" ? 
raw1394_arm_register() doesn't assign "buffers", it basically only registers

address areas. 
  
> Yes, I did. Am I right to call raw1394_iterate_loop in a posix thread? 
> Normally, this should work (I'll try it tomorrow) 
 
Until you have it working I'd suggest not to use any extra threads. 
 
Bye 
Alex 
 

-- 
GMX Weihnachts-Special: Seychellen-Traumreise zu gewinnen!

Rentier entlaufen. Finden Sie Rudolph! Als Belohnung winken
tolle Preise. http://www.gmx.net/de/cgi/specialmail/

+++ GMX - die erste Adresse für Mail, Message, More! +++




