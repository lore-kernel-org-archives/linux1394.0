MIME-Version: 1.0
In-Reply-To: <tkrat.2795e24c9318eace@s5r6.in-berlin.de>
References: <tkrat.2795e24c9318eace@s5r6.in-berlin.de>
From: Kay Sievers <kay.sievers@vrfy.org>
Date: Mon, 12 Jul 2010 11:05:41 +0200
Message-ID: <AANLkTingRNdIkxFWZjjDhHcF0_z3El8BBu3cWLTcCRhY@mail.gmail.com>
Subject: Re: [PATCH udev] rules: add more FireWire IDs: Point Grey IIDC; AV/C 
	+ vendor unique
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-hotplug@vger.kernel.org, Damien Douxchamps <ddsf@douxchamps.net>

On Sun, Jul 11, 2010 at 12:32, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> 1. IIDC cameras from Point Grey use the vendor OUI as Specifier_ID
> instead of the 1394 TA's OUI but are otherwise fully compliant to the
> IIDC spec. Their device files should be accessible like those of any
> other IIDC cameras.
>
> 2. Originally, the Software_Version of devices that implement FCP
> (IEC 61883-1 Function Control Protocol) was meant to be a bitmap of all
> command sets that an FCP capable unit supports. =C2=A0Bitmap flags are
> defined for AV/C, CAL, EHS, HAVi, and vendor unique command sets.
> Software_Version was revised to be a simple identifier instead, and
> devices that support several command sets were meant to instantiate one
> unit directory for each command set. =C2=A0Still, some devices with the f=
lags
> for AV/C and vendor unique command sets combined were released (but
> apparently no devices with any other flag combinations). =C2=A0These rare=
 but
> existing AV/C + vendor unique devices need to be accessible just like
> plain AV/C devices.

Applied.

Thanks,
Kay



