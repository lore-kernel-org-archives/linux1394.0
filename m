content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: Re: Initialization Differences between Windows and Linux OHCI
Message-ID: <C00B6C1383C86F4FAF2A4AF408B241A72E6E40@hi-mail01.de.bosch.com>
From: "Reinhardt Danilo (FV/SLM)" <Danilo.Reinhardt@de.bosch.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 04:00:04 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Linux1394 (E-Mail)" <linux1394-devel@lists.sourceforge.net>

Thanks Arne.=20

I dont know if its a WDM driver or if its build on top of m$ originals driv=
er, but i've run a wdm sniffer on the driver and got some output. I've no i=
dea how to interepret this output. I will try to read the ddk.=20

Do you know the packet format for ohci wdm packets?



-----Urspr=FCngliche Nachricht-----
Von: Arne Caspari [mailto:arnem@informatik.uni-bremen.de]
Gesendet: Dienstag, 22. Juni 2004 12:23
An: Reinhardt Danilo (FV/SLM)
Cc: linux1394 mailing list
Betreff: Re: Initialization Differences between Windows and Linux OHCI


Reply to the mail from Danilo Reinhardt (Danilo.Reinhardt@de.bosch.com):

> Arne, there are such wrappers out there?

There are certainly no wrappers for bus drivers out there. But since we are=
 only interested in the driver initialization, you won't need a full wrappe=
r.=20

I think NDISWRAPPER does a similar thing to network drivers - maybe it can =
be used as a base.=20

How does the nital driver fit into the system? Is it on top of the standard=
 windows OHCI driver? In this case you might get away with a simple WDM sni=
ffer to see what it passes down to the OHCI driver.=20

 -Arne


>=20




