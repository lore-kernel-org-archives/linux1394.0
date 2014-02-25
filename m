From: =?koi8-r?B?7cHM2dvF1yDtycjBycw=?= <miha.malyshev@yandex.ru>
In-Reply-To: <530CF745.40309@ladisch.de>
Subject: Re: [FFADO-devel] [alsa-devel] [PATCH 52/52] bebob: Add support for
	M-Audio special Firewire series
MIME-Version: 1.0
Message-Id: <169421393359142@web13g.yandex.ru>
Date: Wed, 26 Feb 2014 00:12:22 +0400
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

I have posted on wiki my findings about fcp transaction timings and some ot=
her info about timing for fw 1814. It worked good in my version of Takashi'=
s driver. Unfortunatly I forgot to push it to my fork of git repo befor I m=
oved to Finland and cannot do it remotly right now. I have implemented spec=
ial fcp related function specially for fw 1814 which deals with timeouts ab=
out 350ms and when driver sets samplong rate there must be 1s delay before =
any following fw write operation

--Michael

26.02.14, 00:05, "Clemens Ladisch" <clemens@ladisch.de>":
>=20
> Takashi Sakamoto wrote:
> > Can I request your comment for this patch about a quirk of transaction?
> >
> > M-Audio Firewire 1814 and ProjectMix I/O often send no response against
> > driver's request, even if the device handle the request.
> >
> > For CMP and Isochronous Resource Management, this quirk works badly.
> > When a request from driver is handled by the device but the device
> > don't respond, the drivers (firewire_core/snd-firewire-lib) retry the
> > request. Then a response for the second request brings error because
> > the operation for connection or isochronous resource management is
> > already done in device side.
>=20
> Maybe we should change how these functions handle timeouts.  Any other
> error code indicates that the lock transaction failed definitely, but
> after a timeout, we don't know if it was the request or the response
> that got lost.
>=20
> We could try to read the register, and, if we see that the change that we
> tried to do actually happend, assume that our driver's transaction did
> this change.
>=20
> Are read transactions more reliable than locks?  If not, we might need
> to increase the number of retries for these devices.
>=20
> > Against this quirk, I want to merge this patch for upstream
>=20
> This patch (no. 52) does not change the CMP code.
>=20
>=20
> Regards,
> Clemens
>=20
> -------------------------------------------------------------------------=
-----
> Flow-based real-time traffic analytics software. Cisco certified tool.
> Monitor traffic, SLAs, QoS, Medianet, WAAS etc. with NetFlow Analyzer
> Customize your own dashboards, set traffic alerts and generate reports.
> Network behavioral analysis & security monitoring. All-in-one tool.
> http://pubads.g.doubleclick.net/gampad/clk?id=3D126839071&iu=3D/4140/ostg=
.clktrk
> _______________________________________________
> FFADO-devel mailing list
> FFADO-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/ffado-devel


--=20
=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =C9=DA =CD=CF=C2=C9=CC=D8=CE=CF=CA =F1=CE=C4=
=C5=CB=D3.=F0=CF=DE=D4=D9: http://m.ya.ru/ymail



