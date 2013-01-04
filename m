Date: Fri, 4 Jan 2013 20:20:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Is physical dma going away?
Message-ID: <20130104202042.5a2fc39a@stein>
In-Reply-To: <CAObL_7HHS9hGQiGX9fW+01T=jdqcH52RYYg9Z-DOvA8RriiRpQ@mail.gmail.com>
References: <CAObL_7Fc86hUqonJY5ou9tn41Wv9YYayUZVCk+H48PNFsaU3jg@mail.gmail.com>
	<f60f530c-d8ea-47bd-ba83-f5f9d78b9334@email.android.com>
	<CAObL_7HHS9hGQiGX9fW+01T=jdqcH52RYYg9Z-DOvA8RriiRpQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Lutomirski <luto@mit.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 04 Andrew Lutomirski wrote:
> On Jan 4, 2013 12:53 AM, "Clemens Ladisch" <clemens@ladisch.de> wrote:
> >
> > Andrew Lutomirski wrote:
> > >Are there any plans to make SBP-2 work without physical DMA
> >
> > Yes (without any definite time frame).

Anybody is welcome to submit a respective patch, anytime.

(I for one am not going to work on this particular feature myself anytime
soon because there is so much more other 1394 driver work to be done which
is more interesting to me.  Alas it's been a long time ago that I last
wrote more than a trivial one- or two-line patch.  The dayjobs are too
draining these days.)

> > > and to then disable physical DMA completely?
> >
> > Not by default; it's too useful an optimization.
> 
> I looked at the spec, and it's rather impenetrable to me.  If
> PhysicalUpperBound is set to zero, then physical requests hit the AR DMA
> engine, which looks at context programs, and I don't really understand what
> happens next.  Can these context programs be used to emulate physical DNA
> while restricting the allowable memory ranges to actual mapped DMA buffers?

PhysicalUpperBound is optional and is in fact not implemented by the vast
majority of OHCIs.  The practical way to "disable" physical DMA is simply
by leaving the PhysicalRequestFilter bits off.

What happens if an inbound request is handled by the AR DMA unit instead
of the physical response unit can be explained in different ways.

In terms of the OHCI specification:  One of the two Asynchronous Receive
DMA units is getting into gears (chapter 8).  The OHCI writes the incoming
request packet into a memory buffer which the system software announced to
the OHCI beforehand by means of one or more descriptors.  (A series of
descriptors is a DMA program.)  Then it writes status into the
descriptor(s).  Finally it issues an interrupt to the CPU.  System
software then looks at the descriptor(s) for status and at the buffer(s)
for packet headers and payload.

The IEEE 1212 address to which the request was directed has no bearing for
where the OHCI writes the request payload.  Instead, system software looks
at the IEEE 1212 address as it is preserved in the packet header and deals
with it as it sees fit.

In terms of the firewire-ohci implementation:  The ar_context_tasklet
handles incoming requests (except for physical request) and incoming
responses.

In terms of the firewire-sbp2 implementation:  The driver already uses the
normal AR DMA.  But not for SBP-2 ORBs, SBP-2 page tables, or SCSI buffer
pages, but only for SBP-2 status.  Have a look at sbp2_status_write(), and
you get a rough idea what needs to be done to use this DMA type also for
the other SBP-2 protocol elements:
  - firewire-sbp2 first needs to register an IEEE 1212 address range with
    firewire-core, using fw_core_add_address_handler().  It could do this
    dynamically for each element to be transferred (ORB, page table, buffer
    page).  Or it could statically register one large address range
    beforehand and later use an internal dynamic allocation/ mapping
    scheme to translate between kernel logical addresses and IEEE 1212
    addresses.  Obviously the latter way would be both simpler and better
    performing.
  - In a handler of the same type as sbp2_status_write(), firewire-sbp2
    needs to inspect the IEEE 1212 address of the incoming request, look
    up to which SBP-2 ORB, SBP-2 page table, or SCSI buffer page it is
    directed to, and deal with it accordingly.  I.e.:  Construct a read
    response which contains ORB data.  Or construct a read response which
    contains page table data.  Or construct a read response which contains
    SCSI buffer data in case of a WRITE-like SCSI request.  Or copy
    write request payload into the SCSI buffer and send a small write
    response in case of a READ-like SCSI request.
-- 
Stefan Richter
-=====-===-= ---= --=--
http://arcgraph.de/sr/



