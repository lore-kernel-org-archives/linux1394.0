Message-ID: <482E0CC2.50200@s5r6.in-berlin.de>
Date: Sat, 17 May 2008 00:37:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Read Configuration Rom
References: <200803041422.59490.jwilson@redhat.com>	<47CDAD6C.1060206@s5r6.in-berlin.de>	<001c01c8b762$d5475900$7fd60b00$@com>	<482DBEAF.4000106@s5r6.in-berlin.de>
	<002901c8b79c$aac3f7d0$004be770$@com>
	<482E08F8.7050806@s5r6.in-berlin.de>
In-Reply-To: <482E08F8.7050806@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
[configuration ROM]
> is a tree-like data structure.  The items in its can have a 
> few different types.  The type of a ROM element and to some extent the 
> meaning of the element is marked up by the most significant byte of the 
> element.
> 
> Have a look into the IEEE 1212 spec, or if you don't have this yet, into 
> Don Anderson's FireWire System Architecture.  Maybe this ROM part which 
> you are after is even a standard AV/C ROM entry which is explained in 
> one of the AV/C specs.  (IEEE 1212 and Anderson's book don't cover AV/C 
> specifics.)

Actually you can also get some clues by the two examples of 1394 
high-level drivers which I mentioned:
drivers/ieee1394/sbp2.c::sbp2_parse_unit_directory()
drivers/firewire/fw-sbp2.c::sbp2_scan_unit_dir()

Read this straight-forward source code together with the SBP-2 spec 
chapter 7.  You can get this spec at 
http://www.t10.org/ftp/t10/drafts/sbp2/sbp2r04.pdf

This code reads simple quadlet sized entries and also recourses into 
subdirectories of the unit directory, so it already gives a pretty 
general picture of how to parse the configuration ROM.  As you can see 
from the code and the spec, it is fundamental to know for which key ID 
to look, while the particular offsets in the ROM don't matter at all.
-- 
Stefan Richter
-=====-==--- -=-= =---=
http://arcgraph.de/sr/



