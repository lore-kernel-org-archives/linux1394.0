Date: Fri, 29 Jan 2021 18:04:14 +0100
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: firewire-ohci fails to initialize Texas Instruments
 XIO2213A/B/XIO2221 based controller on realtime kernels [5.4.91-rt50,
 5.10.8-rt24]
Message-ID: <20210129170414.ugrlb6hpcnbiqqbf@linutronix.de>
References: <YAwPoaUZ1gTD5y+k@hmbx> <YBJZk9/77+E0TRk4@lx-t490>
 <YBMvmU+kp11f7+wF@hmbx>
MIME-Version: 1.0
In-Reply-To: <YBMvmU+kp11f7+wF@hmbx>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Runge <dave@sleepmap.de>
Cc: "Ahmed S. Darwish" <a.darwish@linutronix.de>, linux-rt-users@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On 2021-01-28 22:41:45 [+0100], David Runge wrote:
> kernel log for mainline:
> https://pkgbuild.com/~dvzrv/bugs/2021/01/linux-5.4.91-kernel.log
>=20
> kernel log for rt (no dice :-/):
> https://pkgbuild.com/~dvzrv/bugs/2021/01/linux-5.4.91.50.arch1-kernel.log

I don't see anything wrong. There is small difference in timing and then
the RT version does not do a thing while !RT keeps reseting=E2=80=A6
Could you try non-RT with the
	threadirqs

option?

Sebastian



