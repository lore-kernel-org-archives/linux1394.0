Subject: Re: In-tree version of new FireWire drivers available
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30701241630o6995d115je8e37a1d1eb6252f@mail.gmail.com>
References: <59ad55d30701231948u5f1e02d8x3d06553cb373e5be@mail.gmail.com>
	<45B75FDB.1000004@joow.be>
	<59ad55d30701241245l7671af23w3e19a83621c6fb51@mail.gmail.com>
	<45B7CD78.8010907@mit.edu>
	<59ad55d30701241630o6995d115je8e37a1d1eb6252f@mail.gmail.com>
Date: Wed, 24 Jan 2007 21:17:00 -0500
Message-Id: <1169691420.16086.4.camel@eastgate-five-sixty-four.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, Pieter Palmers <pieterp@joow.be>, linux-kernel@vger.kernel.org

On Wed, 2007-01-24 at 19:30 -0500, Kristian H=C3=B8gsberg wrote:

> The problem isn't packets that are too big, the problem is we can get
> unexpected / too many empty packets, which will then cause the DMA
> engine to move on to the next descriptor before the payload buffer has
> been completely filled.=20

I was under the impression that for an empty packet, the descriptor
wouldn't fire at all.  Is that not correct?

-David




