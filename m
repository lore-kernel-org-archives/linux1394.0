From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: Initialization Differences between Windows and Linux OHCI
Message-Id: <20040622084310.6b1631ab.rddunlap@osdl.org>
In-Reply-To: <C00B6C1383C86F4FAF2A4AF408B241A72E6E40@hi-mail01.de.bosch.com>
References: <C00B6C1383C86F4FAF2A4AF408B241A72E6E40@hi-mail01.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 08:46:48 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Reinhardt Danilo (FV/SLM)" <Danilo.Reinhardt@de.bosch.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 22 Jun 2004 12:59:44 +0200 Reinhardt Danilo (FV/SLM) wrote:

| Thanks Arne.=20
|=20
| I dont know if its a WDM driver or if its build on top of m$ originals dr=
iver, but i've run a wdm sniffer on the driver and got some output. I've no=
 idea how to interepret this output. I will try to read the ddk.=20
|=20
| Do you know the packet format for ohci wdm packets?

There is a USB "snoopy" driver for Windows that logs all USB traffic.
Maybe it could be modified for IEEE 1394.... (if I'm understanding
the discussion)

http://www.wingmanteam.com/usbsnoopy/
and Snoopy Pro:
http://sourceforge.net/projects/usbsnoop/


| -----Urspr=FCngliche Nachricht-----
| Von: Arne Caspari [mailto:arnem@informatik.uni-bremen.de]
| Gesendet: Dienstag, 22. Juni 2004 12:23
| An: Reinhardt Danilo (FV/SLM)
| Cc: linux1394 mailing list
| Betreff: Re: Initialization Differences between Windows and Linux OHCI
|=20
|=20
| Reply to the mail from Danilo Reinhardt (Danilo.Reinhardt@de.bosch.com):
|=20
| > Arne, there are such wrappers out there?
|=20
| There are certainly no wrappers for bus drivers out there. But since we a=
re only interested in the driver initialization, you won't need a full wrap=
per.=20
|=20
| I think NDISWRAPPER does a similar thing to network drivers - maybe it ca=
n be used as a base.=20
|=20
| How does the nital driver fit into the system? Is it on top of the standa=
rd windows OHCI driver? In this case you might get away with a simple WDM s=
niffer to see what it passes down to the OHCI driver.=20
|=20
|  -Arne



