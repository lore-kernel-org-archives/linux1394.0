From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 2.6.0-test7 nforce2 ipod problem
Message-ID: <NDBBLGIKBJENLAMOLFHGIEOGDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <200310282026.38483.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 13:13:12 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> >
> > What motherboard and Phy are you using?
>
> I'm using a Epox 8RDA+ motherboard.It has an MCP-T south bridge.
> The PHY is...
> RT8801B. Aha.
>
> I connected the two machines together. Neither saw each other.

Can you figure out who's Phy is on the OHCI adapter card in the other
machine? TI? Via? Something else?
>
> Next step: some PHY register dumping code. Maybe its the RT8801B
> thats the problem here.. hmm...

Possibly, but I hate to jump to conclusions like that too quickly. At least
3 motherboard manufacturers that I found are using this Phy. They all seem
to be well accepted motherboard, although in the reviews I see that Windows
gets run but the 1394 ports don't get tested, so who knows?

It's not uncommon for motherboard manufacturers to release updates from time
to time to address bugs. Like Ben and I were saying a day or two ago, all of
these chips have bugs. Although it does seem to me that if the following is
the case:

1) iPod+OHCI Adapter card == PASS
2) iPod+8801B == FAIL
3) OHCI+8801B == FAIL

that the common factor is the 8801B. That boils it down, I think, to on of
the following:

1) All 8801B's
2) All Epox 8RDA+ motherboards
3) You have a bad motherboard

Is there *any* realistic chance that you'd consider adding dual-boot
capability to assess whether this works with Windows? If not, I understand,
but I wouldn't know how to proceed from here. Maybe someone else would have
an idea....

Mark





