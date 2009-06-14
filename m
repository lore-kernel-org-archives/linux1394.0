Message-ID: <4A355E6A.6070302@s5r6.in-berlin.de>
Date: Sun, 14 Jun 2009 22:32:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Current IPv4 over 1394 patches
References: <tkrat.9bb1809b35e20197@s5r6.in-berlin.de>
	<tkrat.f636497689539e14@s5r6.in-berlin.de>
In-Reply-To: <tkrat.f636497689539e14@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

I wrote:
> In a test before that, I ran drivers with patches which I wrote
> yesterday; I'm going to post them in a minute.  In this test, I
> successfully copied a ~500 MB file from Mac/sshd to Linux/scp.  Then I
> tried to copy the file again from Mac/scp to Linux/sshd, and Linux
> locked up at a transfer progress of 6080 kB (panic in atomic context; no
> panic message collected).

Maybe OS X's FireWire MTU of 2030 has something to do with it, perhaps 
combined with the fact that firewire-ohci's AR buffers consist of no 
more than 2 pages at a time (i.e. 8192 bytes on x86).

Linux--Linux tests with my latest variant of firewire-net vs. eth1394 
went well though.  eth1394 has difficulties to keep up sometimes 
("fw-host0: Waking dma ctx=0 ... processing is probably too slow", an 
old issue) but at least scp can cope.  Speed was in the order of 
magnitude of 15 MB/s on an S400 connection.  I saw similar speeds with 
the OS X peer.

Linux--Win XP works too, though very slow: between 2 and <4 MB/s over 
S400 measured with WinSCP.  However, OS X--Win XP shows about the same 
speed.

modprobe -r firewire-ohci crashes in fwnet_remove if attempted with 
firewire-net inserted and the interface brought up earlier (or rather in 
fwnet_remove -> fw_iso_context_stop, at least now that I recompiled with 
debug info).  Or if that doesn't crash, a subsequent reloading of 
firewire-ohci has been seen to crash in fwnet_probe.
-- 
Stefan Richter
-=====-==--= -==- -===-
http://arcgraph.de/sr/



