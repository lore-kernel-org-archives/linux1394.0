MIME-Version: 1.0
In-Reply-To: <20110325003412.209963aa@stein>
References: <bug-31432-35532@https.bugzilla.kernel.org/>
	<201103210659.p2L6xXQi019212@demeter2.kernel.org>
	<AANLkTimvEUdz+nTY80dTCSEPv5vGYiPKcGoxxkrm0OS9@mail.gmail.com>
	<20110324214237.7cd4a0cf@stein> <20110325003412.209963aa@stein>
From: =?UTF-8?Q?Ja=C5=A1a_Bartelj?= <jasa.bartelj@gmail.com>
Date: Sat, 26 Mar 2011 13:26:37 +0100
Message-ID: <AANLkTik-A_e8QtYeVpcynVDTxixXOEf+bh6PpzxtcRTO@mail.gmail.com>
Subject: Re: [Bug 31432] Resume from suspend fails on new FireWire stack
	(TSB43AB22/A IEEE-1394a-2000 Controller)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bugzilla-daemon@bugzilla.kernel.org

> one question for posterity: =C2=A0Do you have a chance to open the case a=
nd
> have a look what is stamped on the chip? =C2=A0I wonder whether this is a
> TSB43AB22 or TSB43AB22A.

Sure, the markings on the chip are:
6AA0LTW
TSB43AB22A
_G4_

> At the moment, I tend to think this bug should be closed because this is =
very
> probably a hardware defect.  (And if it is, it is of a kind that cannot
> sensibly worked around in the driver.)

That's unfortunate to read because on the older ieee1394 stack the
system didn't fail at resume.
Myself, I can just disable the device in BIOS and cease concerning
myself about it in general the old behaviour was better.

Thank you for your time!



