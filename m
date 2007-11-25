Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <474991BC.2040105@s5r6.in-berlin.de>
References: <473B8193.4020503@redhat.com> <474991BC.2040105@s5r6.in-berlin.de>
Date: Sun, 25 Nov 2007 10:35:24 -0500
Message-Id: <1196004924.9519.49.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2007-11-25 at 16:16 +0100, Stefan Richter wrote:
> I tested it now on a Mac mini with its OHCI 1.0 FW323 controller, under
> 2.6.24-rc3/x86-64.  Kino still crashes when entering the capture tab as
> reported earlier.  Dvgrab behaves like you describe:  A few buffer
> underruns, many artifacts.  I am not familiar with the DV format, but
> there doesn't seem to be a correlation between underruns and artifacts.
> 
> CPU utilization is very low (most of the time just 1% according to top;
> this is a 2.33 GHz Core 2 Duo).  On this machine, dvgrab does not
> segfault on exit.
> 
> I had no artifacts in the tests with Juju on the other PC with OHCI 1.1
> cards.  Also no artifacts when I tested on this Mac mini with the old
> drivers.

To force an apples-to-apples comparison, you could add a line to the
code to force the OHCI 1.1 card to use the 1.0 code path (since the 1.1
chipset will support all the 1.0 features).  That way you can be
confident the difference is not just due to one chipset being crappy.

-David




