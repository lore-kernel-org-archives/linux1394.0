From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030128221515.A10576@morpheus>
References: <OF1BC5E6C8.5A637894-ONC1256CBC.0051FAE1@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF1BC5E6C8.5A637894-ONC1256CBC.0051FAE1@guardianit.se>; from Mathias.Sundman@sungard.se on Tue, Jan 28, 2003 at 04:46:20PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 28 19:16:05 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> 2) Skip the whole frame-oriented model, and just use a buffer with a
> minimum required amount of CIP packets within it.

You can do that with rawiso. The buffer can be as small as 2 packets
(or 1 page of memory). Naturally you must worry about overflow, so I'd
recommend a buffer no smaller than 50-100 packets.

> If I also transmit the empty CIP packets over IP to the other
> mashine, and simply sends them out in the same way as I recieved
> them, will I get the timing right then, or is it better to let the
> recieving mashine reinsert empty packets where it=B4s apropriate?

I think it will be OK to pass the empty packets through, as long as
you make sure the CIP timestamps are correct for the first full packet
of each frame.

> Is there a new version of dv1394 that uses the new generic ISO API,
> that I could base my code on?

I have programs for transmitting and receiving DV with the new generic
API. I haven't had time to release these as a package, so I'll just
send you the sources via private email.

Regards,
Dan



