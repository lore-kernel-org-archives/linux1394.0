From: Andreas Schwab <schwab@suse.de>
Subject: Re: 2.6.20-rc2: kernel BUG at include/asm/dma-mapping.h:110!
References: <je7iwa1l8a.fsf@sykes.suse.de>
	<1167429171.23340.125.camel@localhost.localdomain>
	<tkrat.f159c58fec599d72@s5r6.in-berlin.de>
Date: Sat, 30 Dec 2006 13:41:16 +0100
In-Reply-To: <tkrat.f159c58fec599d72@s5r6.in-berlin.de> (Stefan Richter's
	message of "Fri, 29 Dec 2006 23:47:04 +0100 (CET)")
Message-ID: <jehcvdo8sz.fsf@sykes.suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Benjamin Herrenschmidt <benh@kernel.crashing.org>, linux1394-devel@lists.sourceforge.net, Linux Kernel list <linux-kernel@vger.kernel.org>, linuxppc-dev@ozlabs.org

Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

> The parent device of my bogus fw-host device should do the trick. Alas I
> can't test on ppc64 or with anything else than ohci1394 driven
> controllers...

Successfully tested on ppc64.

Thanks, Andreas.

--=20
Andreas Schwab, SuSE Labs, schwab@suse.de
SuSE Linux Products GmbH, Maxfeldstra=DFe 5, 90409 N=FCrnberg, Germany
PGP key fingerprint =3D 58CA 54C7 6D53 942B 1756  01D3 44D5 214B 8276 4ED5
"And now for something completely different."



