From: martinvseverdingen@gmx.net
MIME-Version: 1.0
Subject: generic bandwidth restriction?
Message-ID: <1447.1090824419@www40.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 25 23:48:01 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi to all of you,

I realized a bandwidth restriction of 32 MByte/s for one OHCI board. I know
this is true for isochronous transfers but not for Asynchronous. Is there
any chance to avoid this or does anyone has a pointer to the source file
where the restriction takes place? I measured this boundary with multiple
configurations of different firewire asynchronous devices. I assume there is
no valid way to do this without touching the kernel mode driver. I think
this restriction is got to be in the ieee1394core.c module or am I wrong? I
still couldn't find the place so I assume this restriction comes from the
Isochronous restriction. That means this bandwith is restricted for all
transfers on the bus.

Best regards,
Martin




