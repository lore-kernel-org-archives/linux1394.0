Message-Id: <200308312307.h7VN7QiS001378@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: DViCO Momobay FX-2 under 2.4.22/NForce2. What did i miss ?
In-Reply-To: <1062361510.19995.5.camel@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 31 16:08:06 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: any@gmane.org
Cc: linux1394-devel@lists.sourceforge.net

On 31 Aug, Stephane LOEUILLET wrote:
> /proc/scsi/sbp2_0/0 content => S800
> kernel log => S400
> 
> so, who's correct ? 

Both. The sbp2 driver is S800 capable. The FX-2 is a S400 device
afaik. And the NForce2 is also S400 I guess. You get the least
bus speed of all nodes between the host and the respective
target, S400 in this case.
-- 
Stefan Richter
-=====-=--== =--= ----=
http://arcgraph.de/sr/




