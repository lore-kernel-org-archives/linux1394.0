From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGKEPOBIAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1046375139.20328.2024.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 12:07:16 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Dan Dennedy <dan@dennedy.org>, Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

>
> Clause 8.4.2.8 says that nodes must wait 1 second after a bus reset
> before making the new allocations.

Thanks. I just didn't see it this morning, even though I remembered the 1
second part correctly.



> It may even be possible to survive a long bus reset if there is enough
> buffering on the receiving end.  Clause 3.9.2.1 in  1394a-2000 indicates
> the the reason for the arbitrated bus reset is to allow device designer
> to use smaller buffers for smooth iso communication.  This implies that
> with enough buffering it should be possible for iso communication to
> survive a long bus reset.

I agree, and was my original point to Dan yesterday, although better
expressed by you.


>
> I interpret clause 8.2.4.6 about determining the Cycle Master to say
> that the IRM is responsible for setting the force_root bit (as well as
> the other responsibilities in that section) in the absence of a bus
> manager.

I agree, with a reservation --- 1394-2000 Clause 8.4.2.6A sets some
additional requirements and options for how this should or can be done. We
need to look at that also and defer to it over the original 1394-1995
version. For instance, if we are implementing IRM capabilities, and we know
we implement everything in the 1394-2000 spec, then we are allowed to set
our own force_root bit. This includes things like the Channel 31 stuff and
what not. I think that's been important in your ether1394 work?

This could be important when we (the Linux PC) are up and running, but
detached from an operating 1394 bus. When we are attached, we want to have a
more than fair chance of contending to become the IRM, but also want to do
it as per the spec, so we contend to become root in the Tree-ID process. If
we become root, great. If not, then we defer to the device that won. For
instance, we should not become root if we create a bad (slow) topology as we
were connected way out at the end of some branch. The network will operate
better with a root that's in the middle, if it has the required
capabilities.

And this means we finally do away with the force_root hack as a means of
allowing normal users to mess with the bus. I have no problem with
developer's messing with their environments in any way they choose, but if a
Redhat Linux user hooks his PC to an operating Mitsubishi 1394 A/V network,
I want it to perform as per the spec.

Thanks much!

Mark





