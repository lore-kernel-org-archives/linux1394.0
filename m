From: Ben Collins <bcollins@debian.org>
Subject: Re: A question for the rawiso and OHCI experts
Message-ID: <20030430235950.GD372@phunnypharm.org>
References: <1051740977.589.3352.camel@stevek> <20030430184133.A4716@morpheus> <1051747647.589.3413.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1051747647.589.3413.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 30 17:23:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, Apr 30, 2003 at 05:07:24PM -0700, Steve Kinneberg wrote:
> On Wed, 2003-04-30 at 15:41, Dan Maas wrote:
> > * Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> > > A responds to ARP request also via GASP format packet.  The problem is
> > > that Box B reports "ohci1394_0: IR DMA error - OHCI error code 0x10"
> > > repeated 7 times in a row.  When the iso data handler in eth1394 wakes
> > > up, hpsb_iso_n_ready() reports that 8 packets a ready to be read when in
> > > reality only, one packet was received.
> > 
> > Yes, that 0x10 error is puzzling. I admit that the error paths in
> 
> I figured out the event code = 0x10 thing.  A very small blurb in the
> OHCI spec says that software is responsible for clearing xferstatus in
> the descriptor block when receiving via packet-per-buffer mode.  The
> small patch below should fix it.  You'll probably want to verify that
> this patch doesn't break buffer fill mode.

Nice. If folks can verify this, I'll apply it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



