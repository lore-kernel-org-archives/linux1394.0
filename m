Message-ID: <43E68B9A.60404@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 fails if physical DMA disabled and payload >= page size
References: <43E6624A.1070005@s5r6.in-berlin.de> <20060205213054.GK22002@conscoop.ottawa.on.ca>
In-Reply-To: <20060205213054.GK22002@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 15:39:00 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Sun, Feb 05, 2006 at 09:38:34PM +0100, Stefan Richter wrote:
>>Eth1394 is affected by the same problem AFAIU but has a workaround for that.
> 
> I doubt that, actually.  The MTU is too low.

To correct myself: In case of eth1394 it was actually not the AR/AT 
receive DMAs but the IR receive DMA which caused trouble. The underlying 
problem seems similar. Remember "[PATCH] eth1394: workaround limitation 
in rawiso routines"?

>>Is there a way to implement split buffers > PAGE_SIZE for ohci1394's AR 
>>and AT request contexts?
> 
> I don't know.  I'll add it to my list of things to look into when I get
> time :)

Good. I will put a workaround into sbp2 until then.
-- 
Stefan Richter
-=====-=-==- --=- --==-
http://arcgraph.de/sr/



