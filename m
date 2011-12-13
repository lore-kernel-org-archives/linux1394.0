Date: Tue, 13 Dec 2011 15:01:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Error message
Message-ID: <20111213150128.258bf8d6@stein>
In-Reply-To: <CALgD6Lc-E88ZdbFD_cAWYL9U3GR3Mjyi=rYY2D0LKSVxNQdwGg@mail.gmail.com>
References: <CALgD6Lc-E88ZdbFD_cAWYL9U3GR3Mjyi=rYY2D0LKSVxNQdwGg@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Michael Cochez <miselico@jyu.fi>
Cc: linux1394-devel@lists.sf.net

On Dec 12 Michael Cochez wrote:
> I see the following message in /var/log/syslog
> "firewire_ohci: Register access failure - please notify
> linux1394-devel@lists.sf.net"
> I see it also appearing when the computer comes out of hibernate mode.

Thank you for the report.

This message tells that the FireWire controller is in a certain
ill-defined state which the controller specification (OHCI-1394 1.1)
allows but doesn't tell how to recover from it.  It is about the FireWire
bus clock temporarily not being on even though we switched it on, and
therefore some chip registers malfunction.

A while ago we added the "please notify us" log message because we wanted
to learn whether any controllers exist in reality which suffer from this
condition, and what actual problems follow from it.

Which chip is this, according to "lspci -nn | grep 1394"?  There were
several reports lately about an combined FireWire + SDHC controller from
O2 Micro which shows this message:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
http://marc.info/?l=linux1394-devel&m=132309283531423

As you can see from these reports, after this message showed up in the
log, people are typically unable to use FireWire devices, or the PC may
not wake up from hibernation anymore even if no FireWire device was ever
attached.

If you currently do not use any FireWire device, you should probably look
into blacklisting the firewire-ohci kernel module so that is not loaded
during boot --- just to eliminate whatever risk there might be that your
PC does not wake up too on a bad occasion.  How to configure this depends
somewhat on your distribution.  (I have not been using distributor kernels
myself for a long time now, hence I am not familiar with these
configuration details).

Another controller which is known to emit this message is the FireWire
part of the Pinnacle MovieBoard, which is probably based on a comparably
old Fujitsu FireWire part.  But firewire-ohci typically sent a whole storm
of such messages when having to deal with the MovieBoard, and had a
tendency to hang the entire system then.  Current kernels therefore don't
enable that controller anymore, until somebody gets around to implement a
handler for this "register access failure" condition.
-- 
Stefan Richter
-=====-==-== ==-- -==-=
http://arcgraph.de/sr/

