Message-Id: <200403162220.i2GMK34E020599@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: where to start
In-Reply-To: <4056AD6E.7000502@btinternet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 16 14:21:05 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jamaas@btinternet.com
Cc: linux1394-devel@lists.sourceforge.net

On 16 Mar, Jim Maas wrote:
> Is there somewhere I can go to get a list of things to check (newbie 
> here :-(  )   to diagnose why
> my computer will not find an external hard drive connected by 1394?  It 
> works fine via usb 1.1 but would
> prefer speed of 1394.
> 
> hp pavilion ze5200
> Mandrake Community 10.0
> 2.6.3 Kernel I think

This would be on-topic at linux1394-user.

As Ben pointed out, an update of the 1394 drivers might help in
case of any 2.6 kernel. Kernel 2.6.3 should work otherwise,
however if you are going to replace drivers, you might update the
whole kernel as well. But you might lose some functionality of
the Mandrake kernel if you don't know how to get Mandrake
specific patches in.

Therefore, there is a chance that frustration is avoided if you
simply install a 2.4 kernel from Mandrake 10.0. (I suppose they
have one. And I assume that you can deal with possibly different
setup of 2.4 vs. 2.6, e.g. different sound driver names.)

2.4 is stable, 2.6 is not.

Moreover, before you start fix things, you have of course to look
what is actually broken. You need to know
- which drivers are loaded: lsmod
- what these drivers print as error messages: look into
  /var/log/messages
- what devices the 1394 subsystem and the scsi subsystem see:
  /sys/bus/ieee1394/ under 2.6, /proc/bus/ieee1394/ under 2.4,
  /proc/scsi/ under both.

Good luck,
-- 
Stefan Richter
-=====-=-=-- --== =----
http://arcgraph.de/sr/




