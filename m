Message-Id: <200403141034.i2EAYcP6018856@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 14 02:35:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  4 Mar, I wrote:
> Apply the portions you like.

Please consider integrating this patch into the drivers, and into
the 2.4 branch too, although not strictly a bug fix.

There was just another report of this exact problem on
linux1394-user today. And some days before I spotted a VT6306-r46
based card in a web shop, i.e. there are still new cards sold
with this chip. No need to say that they come in the lower price
range and are therefore quite popular.

If you missed the posting with the patch, it is archived here:
http://marc.theaimsgroup.com/?l=linux1394-devel&m=107844007018916&w=2

Thanks,
-- 
Stefan Richter
-=====-=-=-- --== -===-
http://arcgraph.de/sr/




