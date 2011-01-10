Message-ID: <4D2B0AFE.8090400@ladisch.de>
Date: Mon, 10 Jan 2011 14:34:54 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Sending time over serial cable and firewire
References: <alpine.DEB.1.10.1101081743540.9876@org-pc51.fy.chalmers.se>
In-Reply-To: <alpine.DEB.1.10.1101081743540.9876@org-pc51.fy.chalmers.se>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?SMOla2FuIEpvaGFuc3Nvbg==?= <f96hajo@chalmers.se>
Cc: hackers@lists.ntp.org, linux1394-devel@lists.sourceforge.net, chrony-dev@chrony.tuxfamily.org, gpsd-dev@lists.berlios.de

H=C3=A5kan Johansson wrote:
> For firewire, I suspect that the unsolicited direct broadcasting on a
> fixed isochronous channel is a bit 'impolite', perhaps there is a better
> way?

You could allocate the channel and its bandwidth on the IRM (Isochronous
Resource Manager).

A better way would be to send a GASP (global asynchronous stream packet)
on channel 31, which is preallocated for such uses.  If you don't have
the relevant IEEE standard, the GASP format is also described in
RFC 2734, but you have to use your own OUI instead of 0x00005e.


Regards,
Clemens



