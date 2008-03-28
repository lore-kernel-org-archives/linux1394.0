From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH update] firewire: fw-ohci: make sure HCControl register
	LPS bit is set
Date: Fri, 28 Mar 2008 09:51:28 -0400
References: <200803271758.54579.jwilson@redhat.com>
	<200803272352.28900.jwilson@redhat.com>
	<47ECB1F4.80306@s5r6.in-berlin.de>
In-Reply-To: <47ECB1F4.80306@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803280951.28821.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday 28 March 2008 04:53:08 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > Of course, the card still isn't fully functional yet, but this gets it at
> > least one tiny step closer...
>
> What kind of problems remain?

Still seeing the card fail to fire the callback for the phy config packet send 
near the end of fw_card_bm_work(), and the card behaves differently in 3 
different systems:

1) core 2 duo workstation: endless bus resets upon plugging a device in until 
phy config sending added a wait_for_completion, but still regularly hangs at 
that stage. This is the box where I've primarily been working with this card, 
and where I've seen the failed register writes.

2) dual-core opteron workstation: no bus reset problems, and plugging in an 
spb2 device results in its config rom trying to be read, but ultimately fails 
with either a 17 or 18 return value (can't recall exactly).

3) dual xeon workstation: card failed to initialize entirely.

I haven't tried the card out in boxes 2 or 3 in a week or so, not sure if this 
change would have a positive effect on either of those situations...

[...]
> s/reg/lps/

Yeah, good call, especially if we don't really need to look at 
postedWriteEnable. Wasn't sure we did, seemed LPS was definitely the more 
important one.

> > +		fw_error("Failed to set Link Power Status!\n");
>
> Can we do without the exclamation mark?  :-)

Fine by me, I'm not attached to it.

> > +		return -EIO;
> > +	} else if (!(reg & OHCI1394_HCControl_postedWriteEnable)) {
> > +		fw_error("Failed to enable posted writes!\n");
> > +		return -EIO;
> > +	}
>
> I think we don't need the postedWriteEnable test.  IMO it's more of the
> kind which we should only add if we get to know of a card which actually
> fails to enable posted writes.

Sounds good to me. Another update coming in a sec.

> (Posted writes are merely an 
> optimization for usual devices; only PL3507 have been seen to get stuck
> if sbp2's status FIFO isn't posted writes enabled.  Did you BTW know
> that the number in PL3507's name denotes the number of methods to crash
> this chip?)

Hahahahahahahaha! :D

-- 
Jarod Wilson
jwilson@redhat.com



