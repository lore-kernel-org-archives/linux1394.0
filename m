Message-ID: <45980168.1010003@s5r6.in-berlin.de>
Date: Sun, 31 Dec 2006 19:28:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: firewire: additional help in Kconfig
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>	
	<tkrat.8152958199151299@s5r6.in-berlin.de>	
	<tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>	
	<tkrat.b7fadab12b84dbaa@s5r6.in-berlin.de>	
	<tkrat.931f109d0b0bbf76@s5r6.in-berlin.de>
	<59ad55d30612310933t7cd45073ib2c2beded7a1afac@mail.gmail.com>
In-Reply-To: <59ad55d30612310933t7cd45073ib2c2beded7a1afac@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> On 12/31/06, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
>> +         or both stacks together.  If you build both, you should blackl=
ist
>> +         one of ohci1394 or fw-ohci or ensure otherwise that only the
>> +         desired driver stack is loaded.
>=20
> Actually, sbp2 or fw-sbp2 should be blacklisted too, since they use
> the same matching structs.  fw-core will try to load sbp2 if it hasn't
> been black listed or ieee1394 could try to load fw-sbp2.

True. When I had ieee1394+ohci1394 loaded and plugged in an SBP-2
device, both the sbp2 driver and the fw-sbp2(+fw-core) were loaded by
the hotplug agent script. Of course only sbp2 got to play because
fw-ohci wasn't there.

Perhaps a better wording would be:

  If you build both you should blacklist the modules of the old
  or of the new stack to prevent hotplug from loading undesired
  modules.

(Right now I'm a bit too distracted for a fluid writing style, what with
all the noise outside, sbp2 panicking in interrupt, and gphoto2 refusing
to detect the camera with a screenshot of the kernel panic...)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D=3D=3D=3D=3D
http://arcgraph.de/sr/



