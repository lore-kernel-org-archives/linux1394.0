Message-Id: <200502090036.j190ZpZ5002325@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: TSB43AB22/A Toshiba patch
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 16:38:15 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Rob Miller wrote:
> I know from the Japanese web page that 
> the Libretto L1 is affected, and I suspect that the 5105-s607 (US version 
> of my UK laptop) is affected, but don't know the DMI data for either of 
> these.

More models could be added later, based on demand.

> Be that as it may, here's the current revision of the patch. 

Looks very good. The second 'if' clause should probably be moved up
into the first one though. (Furthermore, maybe 'int toshiba=0;' could go
into the #if block, and another #if block could enclose the last 'if'
clause.)

> Probably the dmi_system_id table should go into ohci1394.h ?

No, the place you chose is just fine.
-- 
Stefan Richter
-=====-=-=-= --=- -=--=
http://arcgraph.de/sr/




