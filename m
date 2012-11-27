Date: Tue, 27 Nov 2012 23:47:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: debugfs support
Message-ID: <20121127234738.2ff87d13@stein>
In-Reply-To: <1354051584.2444.31.camel@thor>
References: <1354051584.2444.31.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Nov 27 Peter Hurley wrote:
> At some point before too long, I need to move a bunch of
> debugging/profiling junk in fwserial out of the tty procfs and into
> debugfs. Although I could just do that for fwserial, I thought it might
> be appropriate to do some of the initial setup in the core so that other
> drivers could expose debugfs files, if desired. If that's ok, I'll
> followup with an RFC series.
> 
> I'm also willing to do a little bit of extra work to expose some base
> firewire stats/errors.

As an initial thought:  Hard for me to see how it can be useful.  One
reason why it is hard for me is that I never dealt with debugfs myself.
(And for that matter, I also never dealt with 'perf' so far.  Somebody
once mentioned the idea that nosy could be convered from its private cdev
interface to perf infrastructure.)

When I compare old drivers/ieee1394 with "new" drivers/firewire, then the
simple but ubiquitous firewire_ohci.debug printk facility made a huge
difference.  When talking with end users who are using a precompiled distro
kernel, they can be asked to feed a number into the module parameter and
post the dmesg, and often quite a bit can be learned from this output.
drivers/ieee1394 had something similar but it could only be switched on
and off at compile time rather than runtime, which made that feature mostly
useless.

So, firewire_ohci.debug is IME a feature with moderate code footprint and
little intrusiveness, but is at the same time appreciably useful.

Since I have no personal experience with debugfs (what it can offer, how to
implement debugfs based interfaces, how well it works in deployment ---
e.g., can it be used in end user support), I have no idea at this time
whether it can be useful to the firewire drivers subsystem.  I suppose if
you are interested in introducing debugfs based features, there will be
no way around for you to post your RFC patches so that I can learn what
this is all about and can begin to form an opinion.  (Or better yet, wait
for others to comment and then form my opinion.  But there is shortage
of such commenters.)
-- 
Stefan Richter
-=====-===-- =-== ==-==
http://arcgraph.de/sr/



