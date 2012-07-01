Message-ID: <BAY153-W382DF41517C8EA770817E4B7EB0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_ac991466-bc89-4077-bc62-08705fdef456_"
From: Rob Allen <ra-kernel@hotmail.co.uk>
Subject: RE: [Bug 43244] New: firewire_ohci prevents boot
Date: Sun, 1 Jul 2012 12:55:06 +0100
In-Reply-To: <BLU0-SMTP4409FB70A51AD516797B0B1B7FF0@phx.gbl>
References: <20120513221357.7574ae79@stein> <4FB0A6F6.9050504@ladisch.de>
	<CAE9FiQXA4C8hACXChokL4CZVBDhdh17Qs7tngn5q-pS0U5=bPQ@mail.gmail.com>
	<BLU0-SMTP12B809D527F768CCC42B18B7180@phx.gbl>
	<4FB3B159.2090401@ladisch.de>
	<BLU0-SMTP47479D78AA811CB0B224ADFB71D0@phx.gbl>
	<4FBAA3A5.4070200@ladisch.de> <20120524202610.5c561d99@stein>
	<4FBE8146.1030803@hotmail.co.uk>
	<BLU0-SMTP435F81F04D60963F0755BA9B70F0@phx.gbl>
	<20120605025422.GB6637@ram-ThinkPad-T61>,
	<BLU0-SMTP4409FB70A51AD516797B0B1B7FF0@phx.gbl>
MIME-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linuxram@us.ibm.com
Cc: yinghai@kernel.org, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, linux-pci@vger.kernel.org

--_ac991466-bc89-4077-bc62-08705fdef456_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Ram Pai,

I've attached the logs you requested to the bugzilla entry, but I'm happy t=
o help in any other ways I can. Please let me know if I can help any furthe=
r.

For now, I'm awaiting your response on the next step.

Thanks,
Rob

> Date: Tue, 19 Jun 2012 22:11:40 +0100
> From: ra-kernel@hotmail.co.uk
> To: linuxram@us.ibm.com
> CC: stefanr@s5r6.in-berlin.de; clemens@ladisch.de; yinghai@kernel.org; linux1394=
-devel@lists.sourceforge.net; linux-pci@vger.kernel.org
> Subject: Re: [Bug 43244] New: firewire_ohci prevents boot
>=20
> On 05/06/12 03:54, Ram Pai wrote:
> > We need to determine whether the ohci device behaves abnormally if it g=
ets
> > assigned a address other than what is assigned by the BIOS.
> >
> > To do that; as Yinghai suggested, lets see the contents of the
> > register with and without the patch.
> >
> > output of the following command on a working kernel and a non-working
> > kernel will shed some light.
> >
> > lspci -vvxxx -s 0a:09.4
>=20
> Working kernel:
> https://bugzilla.kernel.org/attachment.cgi?id=3D73871
>=20
> Non-working kernel:
> https://bugzilla.kernel.org/attachment.cgi?id=3D73881
>=20
> > also boot messages on a working kernel will also be helpful.
>=20
> https://bugzilla.kernel.org/attachment.cgi?id=3D73861
>=20
> (Sorry for the delay in getting these.)
>=20
> Thanks,
> Rob
=20=09=09=20=09=20=20=20=09=09=20=20=

--_ac991466-bc89-4077-bc62-08705fdef456_
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<html>
<head>
<style><!--
.hmmessage P
{
margin:0px;
padding:0px
}
body.hmmessage
{
font-size: 10pt;
font-family:Tahoma
}
--></style></head>
<body class=3D'hmmessage'><div dir=3D'ltr'>Ram Pai,<br><br>I&#39;ve attache=
d the logs you requested to the bugzilla entry, but I&#39;m happy to help i=
n any other ways I can. Please let me know if I can help any further.<br><b=
r>For now, I&#39;m awaiting your response on the next step.<br><br>Thanks,<=
br>Rob<br><br>> Date&#58; Tue, 19 Jun 2012 22&#58;11&#58;40 &#43;0100<br>> =
From&#58; ra-kernel&#64;hotmail.co.uk<br>> To&#58; linuxram&#64;us.ibm.com<=
br>> CC&#58; stefanr&#64;s5r6.in-berlin.de&#59; clemens&#64;ladisch.de&#59;=
 yinghai&#64;kernel.org&#59; linux1394-devel&#64;lists.sourceforge.net&#59;=
 linux-pci&#64;vger.kernel.org<br>> Subject&#58; Re&#58; &#91;Bug 43244&#93=
; New&#58; firewire_ohci prevents boot<br>> <br>> On 05/06/12 03&#58;54, Ra=
m Pai wrote&#58;<br>> &#62; We need to determine whether the ohci device be=
haves abnormally if it gets<br>> &#62; assigned a address other than what i=
s assigned by the BIOS.<br>> &#62;<br>> &#62; To do that&#59; as Yinghai su=
ggested, lets see the contents of the<br>> &#62; register with and without =
the patch.<br>> &#62;<br>> &#62; output of the following command on a worki=
ng kernel and a non-working<br>> &#62; kernel will shed some light.<br>> &#=
62;<br>> &#62; lspci -vvxxx -s 0a&#58;09.4<br>> <br>> Working kernel&#58;<b=
r>> https&#58;//bugzilla.kernel.org/attachment.cgi&#63;id&#61;73871<br>> <b=
r>> Non-working kernel&#58;<br>> https&#58;//bugzilla.kernel.org/attachment=
.cgi&#63;id&#61;73881<br>> <br>> &#62; also boot messages on a working kern=
el will also be helpful.<br>> <br>> https&#58;//bugzilla.kernel.org/attachm=
ent.cgi&#63;id&#61;73861<br>> <br>> &#40;Sorry for the delay in getting the=
se.&#41;<br>> <br>> Thanks,<br>> Rob<br> 		 	   		  </div></body>
</html>=

--_ac991466-bc89-4077-bc62-08705fdef456_--



