From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030213200758.A7988@morpheus>
References: <OF5D9B3EC7.26E2986F-ONC1256CCD.0002F31C@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF5D9B3EC7.26E2986F-ONC1256CCD.0002F31C@guardianit.se>; from Mathias.Sundman@sungard.se on Fri, Feb 14, 2003 at 01:40:52AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 13 17:09:02 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> I managed to get the cycle number by reading directly from
> handle->iso_status->xmit_cycle. By using this with the same
> rutine as you used in dvout.c for setting the timestamps I
> do get a picture on my TV, but it=B4s only stable for a couple
> of seconds.

I have a feeling that xmit_cycle is not going to be accurate
enough unless you use the callback API...

> What is diffrent with using this value and transmit with
> raw1394_iso_xmit_write() than using the callback API and
> the cycle number supplied there?

I can think of two reasons: first, the callback API is more efficient
because it sends many packets into the kernel at once - the write()
API calls the kernel once for each packet, so it may not be able to
keep up with the transmitter. Second, in the write() API there is no
way to tell if any packets have been dropped. If a packet is dropped
then xmit_cycle will not correspond to the cycle counter anymore.

You *may* be able to get things working with the write() API, but as
the author of rawiso I highly recommend the callback API for this
application :). The write() API is intended for low-bandwidth
applications that don't send a packet each cycle and don't need to
know the correct cycle number. The callback API is specifically
intended for high-bandwidth streaming applications like DV.

Regards,
Dan



