Date: Sat, 4 Jun 2011 01:06:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: kernel Panic with 1394 ohci driver
Message-ID: <20110604010625.1a37638e@stein>
In-Reply-To: <20110604002938.78c85881@stein>
References: <20110604002938.78c85881@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Joel bourrigaud <joel@bourrigaud.info>
Cc: linux1394-devel@lists.sf.net, Maxime Boulaire <maxime@boulaire.com>

On Jun 04 Stefan Richter wrote:
> On May 31 Joel bourrigaud wrote:
> > i have encoutered the attached kernel panic error. It is written to 
> > notify you then i do as a newbie. I have connected my DV video camera to 
> > capture the video from my second boot W7. it was working good and then i 
> > restart my pc on my first boot LINUX mint. as shown in attached picture 
> > a blue screen of death (from linux) also call kernel panic appears. I 
> > found the work around:
> > shutdown the PC
> > disconnected the 1394 cable
> > power on the PC.
[...]
> I will try to get the message forwarded from sf.net to myself.

I got the message with screenshot forwarded to me.  Transscript:

Kernel panic - not syncing: Fatal exception in interrupt
Pid: 0, comm: swapper Tainted: G   D  2.6.32-5-686 #1
Call Trace:
 [...] ? panic+0x38/0xe6
 [...] ? oops_end+0x91/0x9d
 [...] ? no_context+0x105/0x10e
 [...] ? __bad_area_nosemaphore+0x115/0x11d
 [...] ? up+0x9/0x2a
 [...] ? release_console_sem+0x174/0x1a2
 [...] ? do_page_fault+0x0/0x307
 [...] ? bad_area_nosemaphore+0xa/0xc
 [...] ? error_code+0x73/0x78
 [...] ? at_context_transmit+0xf1/0x480 [firewire_ohci]
 [...] ? tasklet_action+0x67/0xad
 [...] ? __do_softirq+0xaa/0x156
 [...] ? do_softirq+0x31/0x3c
 [...] ? irq_exit+0x26/0x58
 [...] ? do_IRQ+0x78/0x89
 [...] ? common_interrupt+0x30/0x38
 [...] ? mwait_idle+0x62/0x6c
 [...] ? cpu_idle+0x89/0xa5
firewire_ohci_ Register access failure - please notify linux1394-devel@lists.sf.net
 [...] ? start_kernel+0x318/0x31d

I uploaded the screenshot a bit resized to
https://bugzilla.kernel.org/attachment.cgi?id=60702  (as a new bug entry,
https://bugzilla.kernel.org/show_bug.cgi?id=36622 .)

Somebody else reported a "Register access failure" too; I need to look up
where this was.

> A couple of questions:
> 
> Which version of Linux Mint is it?

Seems to be Mint 9 Isadora, according to the kernel version.  But the other
questions are still valid:

> What model of camcorder do you have?
> And which FireWire controller?  (As shown by the command "lspci -nn".)
> 
> Does the crash always happen if you have the camcorder connected at boot?
> Does the crash also happen if you connect the camcorder later after the
> system is finished booting and is running normally?

-- 
Stefan Richter
-=====-==-== -==- --=--
http://arcgraph.de/sr/

