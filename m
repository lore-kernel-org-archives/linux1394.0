From: Bill Fink <billfink@mindspring.com>
Subject: Re: missing delay during driver initialization
Message-Id: <20030425205635.6049b5b1.billfink@mindspring.com>
In-Reply-To: <20030423140952.A5792@morpheus>
References: <20030423162520.GB18353@suse.de>
	<NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com>
	<20030423134420.075ff04a.billfink@mindspring.com>
	<20030423140952.A5792@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 17:57:12 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: mknecht@controlnet.com, olh@suse.de, linux1394-devel@lists.sourceforge.net

On Wed, 23 Apr 2003, Dan Maas wrote:

> * Bill Fink (billfink@mindspring.com) wrote:
> > P.S.  Would it be a terribly bad idea as a quick workaround to be able
> >       to boot directly from a FireWire disk without the need for an
> >       initrd on a separate disk, to have either a compile time or
> >       runtime option to sbp2 to just delay a second or two before
> >       beginning its initialization?
> 
> I think it would work if you just added an appropriate sleep at the
> end of the sbp2 module initialization. (note that the FW devices will
> only appear after both sbp2 and ohci1394 are loaded, so you'd have to
> put the sleep in whichever of those drivers loads *last*).

I'm probably missing something obvious, but wouldn't the delay have
to be at the beginning of the sbp2 initialization rather than the end,
to insure that the ohci1394 initialization was complete.  I'm also
unclear as to when everything is built into the kernel as opposed to
using modules, what controls the order of initialization of the various
drivers?

> A longer-term solution might be to have a semaphore in the nodemgr or
> sbp2 like "bus reset handling complete" or "SBP-2 login complete."
> Then modprobe or maybe a little raw1394 helper program could wait on
> the semaphore.

That does appear to be the proper type of solution, but it's a little
deeper than my current level of knowledge regarding how the kernel
operates.  The delay quick hack is something I could possibly give a
try if I get some spare time sometime to try some experimentation.

						-Bill



