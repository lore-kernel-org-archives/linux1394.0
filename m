Message-Id: <200403022013.i22KD5oV001498@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: ??,?: 800Mbps speed of 1394b card not supported?
In-Reply-To: <PDEJKPHHEKKNFMMLJABMEEAGCBAA.yongyu.ee@polyu.edu.hk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 12:27:03 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: yongyu.ee@polyu.edu.hk
Cc: linux1394-devel@lists.sourceforge.net

On  2 Mar, Y. Yu wrote:
> Some more questions. When you said S800 works with 4096 packet size,
> is that in Asynchronous mode?

Yes, Ben was referring to asynchronous transactions, SBP2 in
particular.

> Another question is, do you know the performance of 1394b Isochronous
> mode ? if follows the 1394b spec. the maximum packet size for the Iso.
> mode can be 8192, that will be much better than the Asynchronous mode
> I think, using only the Asynchronous mode can't fully utilize the
> card's bandwidth, is that right?

Neither async nor iso fully utilize the bus bandwidth. However,
smaller async packets result in noticeable lower throughput on
1394-1995 and 1394a buses compared to larger packets. The reason
is lower ratio between actual traffic and arbitration gaps. But
on a pure 1394b bus with all phys and links operating in 'Beta'
mode, arbitration gaps are eliminiated. Therefore async packet
size should hardly matter on such a bus (from what I understood).

Besides, bandwith utilization is usually not a criterion for the
decision whether a high-level protocol should use async or iso
transactions. In short, async transactions guarantee delivery,
iso transactions guarantee data rate.
-- 
Stefan Richter
-=====-=-=-- --== ---=-
http://arcgraph.de/sr/




