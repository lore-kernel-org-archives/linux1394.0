Message-Id: <200403022106.i22L6noV005792@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
In-Reply-To: <1078192976.4681.3.camel@dell.kberg.us>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 13:20:07 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  1 Mar, Steve Kinneberg wrote:
> How about this patch?  If some who is having problems enables verbose
> debug, then the contents of the serial EEPROM will be output to help
> determine of its corrupted, erased, or whatever.  At the very least, it
> may be possible to determine if certain manufacturers have quality
> control issues.

The extended checks are certainly a good idea. However the few
VT6306-r46 owners out there would perhaps appreciate if their
cards allow 4096 Byte packets. :-) Depending on further feedback
from Tarmigan I'll submit a VT6306 fix which should also go into
the 2.4 line, IMO.
-- 
Stefan Richter
-=====-=-=-- --== ---=-
http://arcgraph.de/sr/




