From: Jarod Wilson <jarod@redhat.com>
Subject: Re: [PATCH RFT 7/7] firewire: sbp2: add workarounds for 2nd and 3rd
	generation iPods
Date: Wed, 28 Jan 2009 17:25:25 -0500
References: <tkrat.6fe4fe5b72231863@s5r6.in-berlin.de>
	<tkrat.b82b9fbc17b1a032@s5r6.in-berlin.de>
	<200901281718.41873.jarod@redhat.com>
In-Reply-To: <200901281718.41873.jarod@redhat.com>
MIME-Version: 1.0
Message-Id: <200901281725.25750.jarod@redhat.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

On Wednesday 28 January 2009 17:18:41 Jarod Wilson wrote:
> > =A0 - Is the "no page tables" workaround really necessary for 2nd gen.
> > =A0 =A0 iPods, or is the 128k limit sufficient as reported for the Ubun=
tu
> > =A0 =A0 8.10 kernel?
>
> Looks to me like the no page tables workaround isn't needed. I could
> have sworn the defaults w/this patch (workarounds 0x48) was actually
> causing dd to fail last night, but I haven't been able to reproduce
> that failure, now that I'm trying (maybe I this ipod mixed up with one
> of the others in the pile...).

Yep, I'm a dummy. The failure I was thinking of was w/the completely
flaky 3rd-gen iPod, just went back and looked at logs.

So far as I can tell, I'm thinking 128k limit + fix capacity should be
okay for both the 2nd and 3rd-gen iPods, and if someone comes up with
evidence that the 2nd-gen does something badly w/the fix capacity
workaround enabled, then we revisit trying to apply the workarounds
more narrowly somehow.

--=20
Jarod Wilson
jarod@redhat.com




