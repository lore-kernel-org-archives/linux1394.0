From: Olaf Hering <olh@suse.de>
Subject: Re: rmmod ohci1394 hangs with 2.6.6rc2, works with 2.6.5
Message-ID: <20040421170815.GA31823@suse.de>
References: <20040421112402.GA7570@suse.de> <20040421130831.GQ3647@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040421130831.GQ3647@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 21 10:09:07 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Wed, Apr 21, Ben Collins wrote:

> On Wed, Apr 21, 2004 at 01:24:02PM +0200, Olaf Hering wrote:
> >=20
> > see attached message. rmmod the hostcontroller driver does not work
> > anymore with 2.6.6rc2, but it did work ok with 2.6.5.
> > this is required for powermanagement on intel.
>=20
> Oh fuck. This is from the removal of accepting the SIGTERM from the
> kernel threads. Which means the kill_proc(hi->pid, SIGTERM, 1) in
> nodemgr.c:nodemgr_remove_host() doesn't kill the proc, and it means it
> waits for ever for it to do so.
>=20
> See if this works. I haven't even test compiled it, so fair warning.

this patch fixes it. thanks!

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



