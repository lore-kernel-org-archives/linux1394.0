From: Ben Collins <bcollins@debian.org>
Subject: Re: IRQ problem on my ohci-ieee1394 adapter?
Message-ID: <20031128165152.GA1844@phunnypharm.org>
References: <E1APlUV-0002tu-00@sc8-sf-list2.sourceforge.net> <20031128163324.6236749BD9@mail.esiee.fr>
Mime-Version: 1.0
In-Reply-To: <20031128163324.6236749BD9@mail.esiee.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 28 09:05:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gregory Heinrich <heinricg@esiee.fr>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Nov 28, 2003 at 05:33:24PM +0100, Gregory Heinrich wrote:
> Hi all,
> I've got a very strange problem on my ohci1394 adapter (SiS board on a
> laptop). The trouble seems to be IRQ related.
> My problem was that I didn't receive response packets. I noticed that
> the driver received response packets only when I kept moving my USB
> mouse. So I had a look at /proc/interrupts and got this:

Is this on a laptop? Is it built-in firewire, or a PCI/Cardbus card? If
it's PCI, try moving it to another slot. Also, what chipset/card is it,
and what kernel are you running?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



