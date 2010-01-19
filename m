Message-ID: <4B564520.9020600@s5r6.in-berlin.de>
Date: Wed, 20 Jan 2010 00:49:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 15077] firewire-net: panic in fwnet_write_complete
References: <bug-15077-4803@http.bugzilla.kernel.org/>
	<201001191920.o0JJKOe7003903@demeter.kernel.org>
In-Reply-To: <201001191920.o0JJKOe7003903@demeter.kernel.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?=3F=3F=3F=3F_=3F=3F=3F=3F=3F?= <basinilya@gmail.com>
Cc: bugzilla-daemon@bugzilla.kernel.org, linux1394-devel@lists.sourceforge.net

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=15077
> 
> 
> --- Comment #4 from leniviy <basinilya@gmail.com>  2010-01-19 19:20:24 ---
> Tried the patch. Problem stays, symptoms changed:
> 1)
> At first I started rsync on tty1. All worked fine until I switched to X. It
> showed me the desktop and the system hung. Keyboard leds not blinking.
> 
> 2) started rsync in gnome-terminal. All worked fine until I switched to tty1.
> It flooded several screens with call traces and hung.

Could both be the same kmemcache corruption bug which I saw, or could be
anything else.

> 3) After the 3rd restart /sys/class/firewire0 not created and dmesg says
> nothing, although firewire_net loaded with no error messages.

Most likely unrelated.

> ...still playing.
> 
>>From the beginning there was another problem; I planned to report it
> separately, but maybe they're connected: very often firewire_net not
> auto-loaded and when I try to modprobe it, or to ifconfig firewire0 or to ping,
> dmesg says:
>  firewire_ohci: isochronous cycle inconsistent

Shouldn't be an issue if it only happens on bus topology changes.  It is
known to happen when the cycle master changes.  It should not affect
firewire-net.

> or
>  firewire_core: giving up on config rom for node id ffc1
> and the only solution is to reboot and try again.

In this situation,
# modprobe -r firewire-ohci
# modprobe firewire-ohci debug=7
could give more information.  This could be unreliable hardware.

The PC which gave up had the Agere FW322/323, right?  What controller is
on the peer?
-- 
Stefan Richter
-=====-==-=- ---= =-=--
http://arcgraph.de/sr/



