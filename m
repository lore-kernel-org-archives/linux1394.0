Message-ID: <B24387D33D980A478A2BE113479D3D46C2CF40@SERVER-FILE-4>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Subject: kernel 2.6.12.4 CSR_BROADCAST_CHANNEL problem
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 01:04:11 2006
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

we are facing a serious problem on a system that runs with kernel 2.6.12.4. 
Actually, the problem occures in case of a CSR_BROADCAST_CHANNEL 
command followed by the FORCE_ROOT phy packet. The behaviour on the
bus seems to be correct but the PC doesn't response to any write-
or read request from our devices but it sends writeblockreq, writereq 
and readreq's. In other words the receive "channel" (channel is of course
the wrong terminology) is blocked in some way.
I assume it has something to do with the problem that's described and 
fixed by this patch from Stefan:
http://marc.theaimsgroup.com/?l=linux1394-devel&m=113370052624172&w=2

The patch seems to be integrated in 2.6.15, as well. Probably it's worth
a try?

The device that's not responding in this case is a fully ieee1394a 
compliant device ( Texas Instruments tsb43xxx ohci controller ). Did 
anybody see a similar behaviour in the past? I have never seen a problem
like that in 2.6.9 or earlier.

regards
Matthias



