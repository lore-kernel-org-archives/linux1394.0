Message-ID: <474991BC.2040105@s5r6.in-berlin.de>
Date: Sun, 25 Nov 2007 16:16:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
In-Reply-To: <473B8193.4020503@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Of course, I wouldn't yet call it perfect, as my captures (via dvgrab
> and kino) tend to have a touch more artifacts in them than with a 1.1
> controller in the same system and I see the occasional packet dropped,
> but its still a lot better than nothing, eh?

I tested it now on a Mac mini with its OHCI 1.0 FW323 controller, under
2.6.24-rc3/x86-64.  Kino still crashes when entering the capture tab as
reported earlier.  Dvgrab behaves like you describe:  A few buffer
underruns, many artifacts.  I am not familiar with the DV format, but
there doesn't seem to be a correlation between underruns and artifacts.

CPU utilization is very low (most of the time just 1% according to top;
this is a 2.33 GHz Core 2 Duo).  On this machine, dvgrab does not
segfault on exit.

I had no artifacts in the tests with Juju on the other PC with OHCI 1.1
cards.  Also no artifacts when I tested on this Mac mini with the old
drivers.

FWIW I compiled the kernel with CONFIG_NO_HZ=y, CONFIG_HZ=250,
CONFIG_PREEMPT=y, CONFIG_PREEMPT_BKL=y, and a few debug options.  And I
ran the kernel with ondemand CPU frequency scaling.  Will try without
the debug options and with CONFIG_NO_HZ=n, CONFIG_HZ=1000, and
performance CPU ferquency governor in a minute.
-- 
Stefan Richter
-=====-=-=== =-== ==--=
http://arcgraph.de/sr/



