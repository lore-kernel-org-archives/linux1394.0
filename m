Date: Thu, 24 Feb 2011 23:15:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394] fix start_on_cycle on firewire-core
Message-ID: <20110224231547.268422bc@stein>
In-Reply-To: <4D668882.9020702@ladisch.de>
References: <4D5AA7CC.6000706@weiss.ch> <20110215210246.10d46811@stein>
	<4D5EA630.109@weiss.ch> <20110221154817.5bb384c1@stein>
	<4D660F54.400@ladisch.de> <4D6679A8.10200@ladisch.de>
	<4D668882.9020702@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net, Rolf Anderegg <rolf.anderegg@weiss.ch>

On Feb 24 Clemens Ladisch wrote:
> Libraw1394 uses raw1394's convention of cycle numbers always being less
> than one second, i.e., in the range 0..7999.
> 
> Firewire-core uses raw cycle numbers as used by the hardware, i.e., with
> several additional bits for the seconds.  This was correctly handled
> when presenting timestamps returned by the kernel to the application,
> but the application's start_on_cycle value was passed directly to the
> kernel.
> 
> To fix this, do the same calculations that ohci1394 did internally,
> i.e., interpret the start_on_cycle value as relative to the current
> seconds value of the cycle timer.

I did a quick test with a BeBoB device (Terratec Phase X24FW) to ensure
that the patch does not regress.  It doesn't.

Then tested Focusrite Saffire PRO 24.  Alas the issue persists:  Capture
is OK but playback is still silent.

(I did three test runs and connected listened on 2 channel line-out and
headphones.  Connected the sound application's readable ports with either
the expected writable ports of the firewire driver or with all of the
latter's writable ports, to exclude any dumb operator error.  Also checked
that libffado is indeed linked against the libraw1394.so that I just
built...)
-- 
Stefan Richter
-=====-==-== --=- ==---
http://arcgraph.de/sr/



