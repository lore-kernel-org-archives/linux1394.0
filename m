Message-Id: <200406050827.i558RApn020816@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Datatransfer with SBP2 dieing
In-Reply-To: <1086294451.2857.1.camel@defiant>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun  5 01:28:03 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mblaesing@gmx.de
Cc: linux1394-devel@lists.sourceforge.net

On  3 Jun, Matthias Bl=E4sing wrote:
> I tried with max_speed=3D0, but acctually the whole system freezes.

If you have klogd running in a text console (not in an X
terminal), you will perhaps see a last kernel message e.g. that
it hangs up in an interrupt handler.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- -=3D=3D- --=3D-=3D
http://arcgraph.de/sr/




