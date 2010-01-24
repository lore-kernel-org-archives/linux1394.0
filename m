Message-ID: <4B5CBC65.6010505@s5r6.in-berlin.de>
Date: Sun, 24 Jan 2010 22:32:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de> <4B546B9E.5010509@s5r6.in-berlin.de>
	<4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de> <4B5976DF.4020301@ladisch.de>
	<alpine.DEB.1.10.1001221100570.22769@org-pc51.fy.chalmers.se>
	<alpine.DEB.1.10.1001231224320.23926@org-pc51.fy.chalmers.se>
	<4B5B18D6.9030101@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001231831420.29113@org-pc51.fy.chalmers.se>
In-Reply-To: <alpine.DEB.1.10.1001231831420.29113@org-pc51.fy.chalmers.se>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

H=E5kan Johansson wrote:
[I wrote]
>> Actually, bus_seconds needs to be aligned with the cycle time only
>> 1. when the fw_ohci instance starts up --- or more precisely, when the
>>    very first cycle start packet during the lifetime of the fw_ohci
>>    instance was received,
>> 2. when a cycleInconsistent event happened,
>> 3. when a bus manager wrote to our Bus_Time CSR (not implemented yet).
>>
>> Your method to do it in bus_reset_tasklet(), i.e. after self ID complete
>> events, covers 1. and 2. under most circumstances but does not seem 100%
>> correct to me.
>=20
> Ok.  One thing that I forgot to say was that I did not really know where
> inside bus_reset_tasklet it should be put.  Is that the issue?

Not quite, the issue is the choice of bus_reset_tasklet in the first
place. :-)  bus_reset_tasklet is scheduled after selfIDComplete events,
which correlates with case 1. and very loosely correlates with case 2.,
but is not causally tied to such events.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D=3D---
http://arcgraph.de/sr/



