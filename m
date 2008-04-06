From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: don't append to AT context when its
	=?iso-8859-1?q?not=09active?=
Date: Sun, 6 Apr 2008 19:38:28 -0400
References: <200804041705.16864.jwilson@redhat.com>
	<47F8E763.3090805@s5r6.in-berlin.de>
In-Reply-To: <47F8E763.3090805@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200804061938.28176.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian Hoegsberg <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Sunday 06 April 2008 11:08:19 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > I finally tracked down the issues with this JMicron PCI-e card
> 
> Congrats.
> 
> ...
> > To go along with this change and to make it more obvious when this condition
> > triggers, I've set the busReset bit in the IntMask and enabled logging it, but
> > we still only actually take action and do our full bus reset handling
> > routine triggered off of selfIDComplete.
> 
> What about
> 
> static irqreturn_t irq_handler(int irq, void *data)
> {
> ...
> 	reg_write(ohci, OHCI1394_IntEventClear, event);
> 
> which will now prematurely clear OHCI1394_busReset?
> Maybe write only event & ~OHCI1394_busReset here?

Nothing I can see keys off of that register though. The only other place its referenced is in bus_reset_tasklet, which does nothing but clear it, and bus_reset_tasklet fires based on selfIDComplete... So far as I could tell, clearing it or not really makes no difference here.

-- 
Jarod Wilson
jwilson@redhat.com



