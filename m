Message-ID: <1354066248.2703.33.camel@thor>
Subject: Re: debugfs support
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 27 Nov 2012 20:30:48 -0500
In-Reply-To: <20121127234738.2ff87d13@stein>
References: <1354051584.2444.31.camel@thor> <20121127234738.2ff87d13@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2012-11-27 at 23:47 +0100, Stefan Richter wrote:
> On Nov 27 Peter Hurley wrote:
> > At some point before too long, I need to move a bunch of
> > debugging/profiling junk in fwserial out of the tty procfs and into
> > debugfs. Although I could just do that for fwserial, I thought it might
> > be appropriate to do some of the initial setup in the core so that other
> > drivers could expose debugfs files, if desired. If that's ok, I'll
> > followup with an RFC series.
> > 
> > I'm also willing to do a little bit of extra work to expose some base
> > firewire stats/errors.
> 
> As an initial thought:  Hard for me to see how it can be useful.  One
> reason why it is hard for me is that I never dealt with debugfs myself.
> (And for that matter, I also never dealt with 'perf' so far.  Somebody
> once mentioned the idea that nosy could be convered from its private cdev
> interface to perf infrastructure.)
> 
> When I compare old drivers/ieee1394 with "new" drivers/firewire, then the
> simple but ubiquitous firewire_ohci.debug printk facility made a huge
> difference.  When talking with end users who are using a precompiled distro
> kernel, they can be asked to feed a number into the module parameter and
> post the dmesg, and often quite a bit can be learned from this output.
> drivers/ieee1394 had something similar but it could only be switched on
> and off at compile time rather than runtime, which made that feature mostly
> useless.
> 
> So, firewire_ohci.debug is IME a feature with moderate code footprint and
> little intrusiveness, but is at the same time appreciably useful.

I too appreciate the simplicity and effectiveness of
firewire_ohci.debug. I am not proposing to replace it or duplicate it.

> Since I have no personal experience with debugfs (what it can offer, how to
> implement debugfs based interfaces, how well it works in deployment ---
> e.g., can it be used in end user support), I have no idea at this time
> whether it can be useful to the firewire drivers subsystem.  I suppose if
> you are interested in introducing debugfs based features, there will be
> no way around for you to post your RFC patches so that I can learn what
> this is all about and can begin to form an opinion.  (Or better yet, wait
> for others to comment and then form my opinion.  But there is shortage
> of such commenters.)

No problem. I'll put together an RFC series and we can go from there.
(It will be simple and to-the-point, I promise -- less than 100 lines-of-code).

Regards,
Peter

I've included below what I'm currently spewing
into /proc/tty/driver/firewire_serial when the driver is built with
FWTTY_PROFILING defined. I know it looks a mess but it's valuable info.

For example, for device 4: (which is the loopback device),
                  < 16    32    64   128   256   512  1024  2048  4096  8192
        writes:  13547  5581   941   100     1     4     6     2     0     0
          txns:      4     1     6    18    57   111   304     3     0     0
The "writes:" rows means that the tty layer has sent that number of
writes of those lengths. The "txns:" row shows that the driver has
aggregated those write requests into that number of actual transactions
of those length.

BTW, I can drop the 8192 columns now as well ;)

The idea would be to move this
to /sys/kernel/debug/firewire/firewire_serial, where it doesn't have to
be maintained forever. Also, notice the helpful snapshot state of the
known nodes at the bottom.

fwserinfo: 1.0 driver: 1.0
 0: tx:0 rx:0 cts:0 dsr:0 rng:0 dcd:0 fe:0 oe:0 pe:0 brk:0 dr:0 st:0 err:0 lost:0 pkts:0 thr:0 wtrmk:0 addr:000100000000
                  < 16    32    64   128   256   512  1024  2048  4096  8192
         reads:      0     0     0     0     0     0     0     0     0     0
        writes:      0     0     0     0     0     0     0     0     0     0
          txns:      0     0     0     0     0     0     0     0     0     0
 avail @ unthr:      0     0     0     0     0     0     0     0     0     0
 1: tx:0 rx:0 cts:0 dsr:0 rng:0 dcd:0 fe:0 oe:0 pe:0 brk:0 dr:0 st:0 err:0 lost:0 pkts:0 thr:0 wtrmk:0 addr:000100001004
                  < 16    32    64   128   256   512  1024  2048  4096  8192
         reads:      0     0     0     0     0     0     0     0     0     0
        writes:      0     0     0     0     0     0     0     0     0     0
          txns:      0     0     0     0     0     0     0     0     0     0
 avail @ unthr:      0     0     0     0     0     0     0     0     0     0
 2: tx:0 rx:0 cts:0 dsr:0 rng:0 dcd:0 fe:0 oe:0 pe:0 brk:0 dr:0 st:0 err:0 lost:0 pkts:0 thr:0 wtrmk:0 addr:000100002008
                  < 16    32    64   128   256   512  1024  2048  4096  8192
         reads:      0     0     0     0     0     0     0     0     0     0
        writes:      0     0     0     0     0     0     0     0     0     0
          txns:      0     0     0     0     0     0     0     0     0     0
 avail @ unthr:      0     0     0     0     0     0     0     0     0     0
 3: tx:0 rx:0 cts:0 dsr:0 rng:0 dcd:0 fe:0 oe:0 pe:0 brk:0 dr:0 st:0 err:0 lost:0 pkts:0 thr:0 wtrmk:0 addr:00010000300c
                  < 16    32    64   128   256   512  1024  2048  4096  8192
         reads:      0     0     0     0     0     0     0     0     0     0
        writes:      0     0     0     0     0     0     0     0     0     0
          txns:      0     0     0     0     0     0     0     0     0     0
 avail @ unthr:      0     0     0     0     0     0     0     0     0     0
 4: tx:436738 rx:436738 cts:2 dsr:2 rng:0 dcd:2 fe:0 oe:0 pe:0 brk:0 dr:0 st:0 err:0 lost:0 pkts:500 thr:12 wtrmk:267 addr:000100004010
                  < 16    32    64   128   256   512  1024  2048  4096  8192
         reads:      0     1     6    18    57   111   304     3     0     0
        writes:  13547  5581   941   100     1     4     6     2     0     0
          txns:      4     1     6    18    57   111   304     3     0     0
 avail @ unthr:      1     0     0     0     0     0     0     1    10     0

card: 0000:07:06.0  guid: 00053d00807ac5b4
 fw0.1: node:ffc1 gen:6 sp:2 max:2048 guid:00053d00807ac5b4 mgmt:fffff01e0000 addr:000100004010
 fw1.1: node:ffc0 gen:6 sp:2 max:2048 guid:0800460301c2d69e mgmt:fffff01e0000 addr:000100000000





