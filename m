From: Eduard Bloch <edi@gmx.de>
Subject: Re: [PATCH] Fix rmmod hang when NodeMgr exits
Message-ID: <20041210102221.GA19592@zombie.inka.de>
References: <20041104164020.GC586@conscoop.ottawa.on.ca> <41B94D97.8060301@informatik.uni-bremen.de>
Mime-Version: 1.0
In-Reply-To: <41B94D97.8060301@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 10 02:23:11 2004
Content-Type: text/plain; charset="iso-8859-15"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Moin Arne!
Arne Caspari schrieb am Freitag, den 10. Dezember 2004:

> >This patch adds a missing up() to fix a hang on the _second_ rmmod of any
> >low-level driver.  If nodemgr_host_thread is waiting on hi->reset_sem wh=
en
> >nodemgr_remove_host runs, nodemgr_serialize will be down()ed but never=20
> >up()ed.
> >This results on a hang next time nodemgr_remove_host runs.
> >=20
> >
>=20
> Removal of drivers like eth1394 hangs for me even with the patch. This=20
> bug is there for several kernel versions now. Does anybody know what=20
> might cause this hang? Or does anybody else even suffer the same issue?

I have similar hangup problems. Always the same thing:

if the system is powered up with the external (sbp2) disk attached but
unpowered, it is not recognizing.

Activating the disk -> driver recognizes a new node but hangs after that:

ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Few seconds later:
ieee1394: Error parsing configrom for node 0-00:1023

And here we enter a very delicious state. If I do rmmod ohci1394 it
works, the next modprobe ohci1394 works too. But now it is in some kind
of broken state. It does not detect the device, but I cannot rmmod
ohci1394 either (rmmod hangs, process in D-state).

The only working solution to make the disk work is not to run=20
modprobe ohci1394 again but rmmod ieee1394 and every dependent module
and reload them again.

Kernel 2.6.9, btw.

Regards,
Eduard.
--=20
Es gibt eins, was ich wirklich vermi=DFt habe...
Dein karriertes Jacket.
		-- Dennis Daniel



