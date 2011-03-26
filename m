Date: Sat, 26 Mar 2011 14:26:14 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 31432] Resume from suspend fails on new FireWire stack
	(TSB43AB22/A IEEE-1394a-2000 Controller)
Message-ID: <20110326142614.08057ed6@stein>
In-Reply-To: <AANLkTik-A_e8QtYeVpcynVDTxixXOEf+bh6PpzxtcRTO@mail.gmail.com>
References: <bug-31432-35532@https.bugzilla.kernel.org/>
	<201103210659.p2L6xXQi019212@demeter2.kernel.org>
	<AANLkTimvEUdz+nTY80dTCSEPv5vGYiPKcGoxxkrm0OS9@mail.gmail.com>
	<20110324214237.7cd4a0cf@stein> <20110325003412.209963aa@stein>
	<AANLkTik-A_e8QtYeVpcynVDTxixXOEf+bh6PpzxtcRTO@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?SmHFoWE=?= Bartelj <jasa.bartelj@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, bugzilla-daemon@bugzilla.kernel.org

On Mar 26 Ja=C5=A1a Bartelj wrote:
> the markings on the chip are:
> 6AA0LTW
> TSB43AB22A
> _G4_

OK.  So we are not tripping over a potential unknown issue with the older
TSB43AB22 (which Texas Instruments still ship but don't recommend to use).

[bug closed]
> That's unfortunate to read because on the older ieee1394 stack the
> system didn't fail at resume.
> Myself, I can just disable the device in BIOS and cease concerning
> myself about it in general the old behaviour was better.
>=20
> Thank you for your time!

Bus reset handling and device scanning were fundamentally reworked in the
newer kernel drivers compared to the older ones.  The old code had
races and was ineffective in this department.  That the new code happens to
regress with an apparent defective chip is indeed unfortunate.  But I do
not see how this could be addressed.

Thanks for your good reports and sorry that it did not lead to a
satisfying solution.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D --=3D=3D =3D=3D-=3D-
http://arcgraph.de/sr/



