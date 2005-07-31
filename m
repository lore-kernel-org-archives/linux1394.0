Message-ID: <42ED13A7.9070101@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 100% repeatable way to send firewire out to lunch permanently
 on 2.6.8.1
References: <Pine.LNX.4.44.0507310739320.13193-100000@sasami.anime.net> <42ED0AE6.7020300@s5r6.in-berlin.de> <42ED1073.7010004@s5r6.in-berlin.de> <20050731175946.GA8511@infradead.org>
In-Reply-To: <20050731175946.GA8511@infradead.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 31 11:10:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Christoph Hellwig wrote:
> On Sun, Jul 31, 2005 at 07:54:59PM +0200, Stefan Richter wrote:
>>Well, the LLD can _try_ it, but it may go horribly wrong.
> 
> It seems to work nicely for everyone but sbp2..

Sure. There is be probably something in sbp2 or nodemgr that leads
to a deadlock, although the end of the road as we can see it is
located in the scsi highlevel.
-- 
Stefan Richter
-=====-=-=-= -=== =====
http://arcgraph.de/sr/



