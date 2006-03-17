Message-ID: <441B3553.70604@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Patch proposal ("cycle too long" problem)
References: <200603131929.06692.jeanbaptiste@maunakeatech.com> <4415D9BE.8070400@s5r6.in-berlin.de> <200603171436.28772.jeanbaptiste@maunakeatech.com>
In-Reply-To: <200603171436.28772.jeanbaptiste@maunakeatech.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 17 14:22:00 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jean-Baptiste Mur <jeanbaptiste@maunakeatech.com>
Cc: linux1394-devel@lists.sourceforge.net

Jean-Baptiste Mur wrote:
> I have made more tests and no there's no bus reset before this event. 
> Moreover, I have only one device on the bus which sends 2240 bytes long 
> isochronous packets (+12 bytes for header and CRCs). This means that only 
> about 45 us of the 100 us allowed time slice are used at 400 MHz.

How frequently does the cycle too long interrupt occur?
-- 
Stefan Richter
-=====-=-==- --== =---=
http://arcgraph.de/sr/



