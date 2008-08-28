From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
Date: Thu, 28 Aug 2008 00:56:51 -0400
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<20080826235440.GA24845@student.math>
	<48B4FFA3.7010101@s5r6.in-berlin.de>
In-Reply-To: <48B4FFA3.7010101@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200808280056.51652.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: fenlason@redhat.com

On Wednesday 27 August 2008 03:17:55 Stefan Richter wrote:
> Kyle Spaans wrote:
> > With regards to testing, I've got an older Abit NF7-S based nForce 2
> > system, a 6-6 pin firewire cable, and an Apple G4 Powerbook. I don't have
> > any other kinds of firewire devices. Would I still be able to test those
> > patches?
> >
> > Oh, wait, or are those patches for the newer driver stack? In which case
> > I guess I would have to get firewire working first. :P
>
> Indeed, nForce 2 doesn't work yet.  My hope is that (a) I will have the
> spare time to fix fw-ohci for my ALi controller someday and (b) this
> will bring us also closer to a fix for nForce 2.  They appear to have
> similar issues.

And/or I'll actually have some time to get back to working on firewire stuff, 
since I've got a nforce2 system under my desk just itching to be prodded... 
Unfortunately, several other things have preempted any firewire work of 
late... :(

> PowerBooks should work.  Although if you have a 1st generation G4 PB
> with Uninorth v1 controller, there may still be one or another bug (or
> missing or wrong quirk workaround) which I wasn't able to fix because my
> own TiBook has a damaged PHY, hence never gets further than the first
> self ID complete event.

I've got a Pismo PowerBook G3 with the UniNorth v1 controller here, and it 
does indeed fail to fully function. Can't remember the exact failure mode. 
Another thing I haven't had time to investigate further though. :(

> I believe I saw somebody reporting problems with an aluminum PowerBook a
> while ago on Red Hat's bug tracker but I don't know if that's current.
> If there are still problems with Titanium or Aluminum PowerBooks, we
> would need a report (and then ideas and time for fixing it, together
> with the reporter).

I believe there's an intermittent crash on resume from suspend related to 
firewire on some Titanium PowerBooks, but the Aluminums should all be working 
just fine (mine is, anyway).

> Now, if you wanted to test David's iso reception code and had only two
> PCs but no other isochronous capable FireWire hardware, then it would of
> course be necessary that both PCs actually work with fw-ohci, plus one
> of them needs to be used for isochronous transmission in the test.  Iso
> transmit however is almost untested as yet, hence it is not unlikely
> that bugs pop up in the transmit path (anywhere from fw-ohci through
> fw-core through libraw1394 and even libraries or apps on top of it).
>
> I have to say I haven't taken the time to set up a test regime for iso
> transmit myself yet.

Jay Fenlason's got a standard battery of tests around here somewhere, if I'm 
not mistaken... Maybe he's got some time to give this stuff a spin. Jay? :)

-- 
Jarod Wilson
jarod@redhat.com




