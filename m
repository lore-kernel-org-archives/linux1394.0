From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: IRQ rate for DV
Message-ID: <000701c27b7b$63d14c50$b50aa8c0@mknecht>
MIME-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0210241719040.1740-100000@jeckle.adv>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 09:41:01 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Matthew Spencer' <mxs@adv.sonybpe.com>, 'Ben Collins' <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben/Matthew,
   For my education - I thought this DV stuff was transferred using 61883
and was Iso data? If so, shouldn't the upper limit be 8K IRQ's per second?

Mark

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Matthew
Spencer
Sent: Thursday, October 24, 2002 9:22 AM
To: Ben Collins
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: IRQ rate for DV



On Thu, 24 Oct 2002, Ben Collins wrote:

> On Thu, Oct 24, 2002 at 04:53:53PM +0100, Matthew Spencer wrote:
> >
> > Hi Ben,
> > Thanks for the reply,
> > Our current system does share the IRQ for the PCI devices (only one
other
> > device on the irq line at present).  This wont be  the case when we move
> > on from the development platform, but the project  wont get to that
point
> > unless I can prove the architecture is capable of handling the amount of
> > data.
> >
> > My major worry at the moment tho is that there are ~400 interupts per
> > frame.  Is this the way it has to be, or have I not configured the
OHCI/DV
> > drivers properly?
>
> Not sure. I had thought that DV was supposed to use the buffer-fill
> interrupt instead of the per-packet interrupt. I don't think 400
> interrupts per frame is reasonable. That's ~12000 a second, right? (we
> are talking about video frames, right?)
>

I'm just looking through the OHCI spec now to try and find out whats going
on (I'm new to this, and ony have a shot time to become an /expert/) so
I'll let you know what I find.
I'm over in the UK tho, so were using PAL cameras.  That means it's not as
bad, only ~10000 interupts per second!


--
-----------------------------------------------------
Matthew Spencer       matthew.spencer@adv.sonybpe.com
Sony BPRL                         Tel:+44 1256 483394



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************


-------------------------------------------------------
This sf.net email is sponsored by: Influence the future
of Java(TM) technology. Join the Java Community
Process(SM) (JCP(SM)) program now.
http://ad.doubleclick.net/clk;4729346;7592162;s?http://www.sun.com/javavote
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel





