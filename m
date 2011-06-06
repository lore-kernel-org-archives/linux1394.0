Message-ID: <4DECA5FE.7010803@ladisch.de>
Date: Mon, 06 Jun 2011 12:03:42 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: remove superfluous posted write flushes
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>	<4DBA6B9F.4090807@ladisch.de>	<4DBE5E64.4060004@ladisch.de>	<98F446A1-21F4-467F-BD7B-15C1E794C358@mhlabs.com>	<4DD0BFC2.1060601@ladisch.de>
	<20110602142814.70656678@stein>
In-Reply-To: <20110602142814.70656678@stein>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Side note on context_stop:
>=20
> I checked the behaviour of a few cards on my AMD RS780 based PC.  The two
> AT context stops in bus_reset_tasklet basically always finish at i =3D 0
> since these contexts were idle most of the time in my tests.  (I didn't s=
et
> up a busy AT test case.)
>=20
> IR context stop also finishes at i =3D 0 with XIO2213A and FW643e, also
> usually with TSB43AB22A except for a single occasion on the latter with i
> =3D 1.  On JMB381, NEC Orangelink, VT6306, it takes i =3D 1.
>=20
> The i =3D 1 cases remain also after this micro-optimization:
>=20
>  	for (i =3D 0; i < 10; i++) {
>  		reg =3D reg_read(ctx->ohci, CONTROL_SET(ctx->regs));
>  		if ((reg & CONTEXT_ACTIVE) =3D=3D 0)
>  			return;
>=20=20
> -		mdelay(1);
> +		if (i)
> +			mdelay(1);
>  	}
>  	fw_error("Error: DMA context still active (0x%08x)\n", reg);
>  }
>=20
> Does this matter?  I guess not.

The AT case matters because bus_reset_tasklet() calls context_stop()
with interrupts disabled.

If there are packets queued (and if the controller doesn't 'forget' to
flush them), some wait is likely to be needed.  The core runs out of
transaction labels after 64 queue entries, so the flushing should never
take a long time.

Hmmm, a MMIO read by the CPU takes about 1 =C2=B5s, so if we assume that
memory accesses by a PCI device are just as slow, that would be about
2 =C2=B5s per packet.  Make that faster if the controller does good
prefetching and writes are posted, or slower if the descriptors are
read one word at a time.

These speculations, completely untroubled by any evidence, suggest doing
about fifty iterations with udelay(1) before resorting to mdelay().


Regards,
Clemens



