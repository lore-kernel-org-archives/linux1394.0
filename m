Message-Id: <200401311128.i0VBSRqs007975@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: disk and 2 computers connected to 1394
In-Reply-To: <Pine.LNX.4.44.0401232304400.3103-100000@c-12-118.fx.ro>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  3 17:02:05 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ivanm@fx.ro
Cc: linux1394-devel@lists.sourceforge.net

On 23 Jan, Ivan Milicin wrote:
> If I have 2 computers and a HDD device connected to 1394
> how can I controll witch one can have access to the disk
> drive (one of them can be WinXP and the other Linux, or
> both Linux)?

There is currently no way to control it beyond when the PCs are
connected (and the sbp2 driver module is loaded under Linux).

You can switch the sbp2 driver to non-exclusive login, meaning
that two PCs(initiators) with this option could login into a
SBP-2 target simultaneously. This is only useful with targets
that support multiple initiators and with some sort of filesystem
synchronization between the initiators. IOW, no option for
Windows/ Linux combinations.

Other potential features for the Linux sbp2 driver that allow
control over login policy from user space have been discussed
briefly on this list some times, but there is no implementation
yet that I know of.

You won't be able to control the login policy of the Windows PC
anyway.
-- 
Stefan Richter
-=====-=-=-- ---= =====
http://arcgraph.de/sr/




