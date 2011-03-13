Subject: Re: Kernel Panic when accessing Firewire
Mime-Version: 1.0 (Apple Message framework v1082)
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <20110308191117.1168f731@stein>
Date: Sun, 13 Mar 2011 05:03:41 -0400
Message-Id: <55D44AB8-06A3-4A17-96DD-27303D6891B2@mhlabs.com>
References: <75780A35-ECFA-4EEF-AC26-2592667423B6@mhlabs.com>
	<4D764DAE.1030101@ladisch.de> <20110308191117.1168f731@stein>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Guys,

I just wanted to report that the problem appears to have been with some oth=
er driver stomping the PCIe Root Complex configuration registers so that no=
 PCI access worked -- it did not really have anything to do with FireWire -=
- it was just that I was using FireWire (instead of some other PCIe card).

I am still working out how to move to a newer kernel on this hardware. It d=
oes not appear to be trivial to do and still have access to all the periphe=
rals on the SOC.

Thanks for the help!

B.J. Buchalter
Metric Halo=20
http://www.mhlabs.com
=09





