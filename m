Date: Tue, 15 May 2012 09:24:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't
	work (Register access failure)
Message-ID: <20120515092407.5f989154@stein>
In-Reply-To: <20120514084421.6bec2ecc@stein>
References: <bug-43247-4803@https.bugzilla.kernel.org/>
	<20120514084421.6bec2ecc@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jennifer.li@o2micro.com
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, Anael <anael@free-h.org>

> On May 14 Stefan Richter wrote:
> > Potential solutions, not yet fully confirmed:
> > 
> > (a) After the CycleTimer acces in ohci_enable(), clear regAccessFail
> > and proceed with controller initialization.
> > Patch series:
> > http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394.git;a=shortlog;h=refs/heads/o2micro
> > Configure a file in /etc/modprobe.d/ with the line:
> > options firewire-ohci cycle_timer_hard_fail=0 sclk_retries=0
> > 
> > Or
> > 
> > (b) Defer ohci->bus_time initialization and updates until the bus time
> > CSR is accessed for the first time.
> > Patch:
> > http://marc.info/?l=linux1394-devel&m=133611307930958


On May 15 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=43247
> 
> --- Comment #2 from jennifer <jennifer.li@o2micro.com>  2012-05-15 02:24:16 ---
> Hi,
> 
> I have tried those solution and it is unwoekable.

If
  - neither clearing regAccessFail after cycleTimer access
  - nor avoiding cycleTimer access altogether (at least until applications
    need it, which would be typically not before an A/V device was
    connected)
does help here, then that's disappointing but not entirely surprising...

But just to confirm that I understood correctly:  You succeeded to patch
and load the drivers alternatively with the patches from (a) or just the
single patch from (b), but the problem persisted, right?

[Or was it impossible to modify the kernel, based on the rather sparse
information behind the links?  Ayan George has a kernel package which is
modified according to (a); maybe he and I could extend this such that the
modprobe options are already set to =0 and that Ayan can also upload a
kernel which incorporates (b) if need be.]


> Could you provide any other solutions?

I am not sure, not even what the problem source is.

  - Do our drivers miss to initialize the physical layer part of the
    controller in some way?  There is a tool from Clemens Ladisch which
    can show PHY register contents; let me get back to you with
    instructions how to compile this tool and how to collect possibly
    relevant information with it.

  - Or is the problem source at the 1394 link layer rather than PHY layer?
    I don't have an idea at this point how to find out.

  - Or is it about the PCIe interface?

  - Or maybe a bad interaction between initialization of the 1394
    controller function with that of the flash memory card controller
    functions?

Both the observed behavior (1394 controller only works properly if an
external node is connected before controller initialization) and the
regAccessFail message hint that it is a PHY problem.  But some details of
the malfunction without prior connected external node according to
logs from earlier discussions (selfID, AT-req, AR-resp appear to work,
physical response or AR-req don't work) rather speak for a higher level
problem.
-- 
Stefan Richter
-=====-===-- -=-= -====
http://arcgraph.de/sr/



