From: Olaf Hering <olh@suse.de>
Subject: Re: list corruption in hpsb_packet_sent()
Message-ID: <20040315090906.GA17508@suse.de>
References: <20040308145240.6c61993d.akpm@osdl.org> <20040312233130.GA31228@suse.de> <20040314185456.GA17554@suse.de> <20040314204218.GA6311@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040314204218.GA6311@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 15 01:10:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Sun, Mar 14, Ben Collins wrote:

> > I just got that again on the ibook while updating the gcc cvs tree, 2.6=
.4, revision 1184.
>=20
> Try the latest svn revision (r1190). I've switched to using sk_buff_head
> for the queue's, let's see if that helped.

seems to work better now. Thanks!

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



