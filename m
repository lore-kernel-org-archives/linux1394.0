Subject: Re: [libdc1394-devel] Receiving 2 packets per iso cycle from
	a	single device
From: Damien Douxchamps <ddouxcha@is.naist.jp>
In-Reply-To: <46F21D08.1060804@s5r6.in-berlin.de>
References: <1190083330.5202.37.camel@spiff>
	<46F06526.2020703@s5r6.in-berlin.de> <1190252196.5203.12.camel@spiff>
	<1190254282.14880.6.camel@pisces.mit.edu>
	<46F21D08.1060804@s5r6.in-berlin.de>
Date: Thu, 20 Sep 2007 16:33:45 +0900
Message-Id: <1190273625.5203.103.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Thu, 2007-09-20 at 09:11 +0200, Stefan Richter wrote:
> David Moore wrote:
> > On Thu, 2007-09-20 at 10:36 +0900, Damien Douxchamps wrote:
> >>>> I am testing an IIDC camera (Grasshopper from Point Grey) that can send
> >>>> 2 packets per cycle in isochronous mode.
> >>> To the same channel or to different ones?
> >> Yes, it's on the same channel. According to Point Grey this is within
> >> IEEE1394 specs, but I don't have a clue...
> >>
> > 
> > The OHCI 1394 specification doesn't seem to like the idea of it.  This
> > is the first sentence of section 10.4.2 from the specs
> > (http://download.intel.com/technology/1394/download/ohci_11.pdf).
> > 
> > "Each isochronous receive DMA context can receive one packet per cycle
> > from one isochronous data channel."
> 
> IEEE 1394 clause 6.2.4.13 (Primary packet components --- Channel):
> "A channel field value shall not be repeated within a single isochronous
> cycle."
> 
> It's clearly outside the spec.  Maybe Point Grey can point you to
> controllers which accept this non-compliant behavior and can tell you
> how drivers need to be modified.

Thanks Stephan. It's strange that Point Grey went out-of-specs but
high-performance may be at that price for dedicated apps. I'll check
with them to see if their hardware can't send the video on two channels
instead, as this would be easier to support.

Damien

-- 
  _    Damien 高原 Douxchamps
 ('-   Assistant Professor
 //\   Image Processing Laboratory, NAIST
 V_/_  http://damien.douxchamps.net/




