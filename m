From: Brad Hards <bhards@bigpond.net.au>
Subject: Re: [bug] ieee1394/sbp2 - sleeping in invalid context
References: <200307262224.13705.bhards@bigpond.net.au> <200307270346.50781.d_carpenter@sbcglobal.net> <20030727162450.GM490@phunnypharm.org>
In-Reply-To: <20030727162450.GM490@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200307292228.37368.bhards@bigpond.net.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 05:31:09 2003
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, dan carpenter <d_carpenter@sbcglobal.net>
Cc: linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

[Changing to a more appropriate list than lkml]

On Mon, 28 Jul 2003 02:24 am, Ben Collins wrote:
> On Sun, Jul 27, 2003 at 03:46:50AM -0700, dan carpenter wrote:
> > I think sbp2scsi_queuecommand is called from outside interrupt context.=
=20
> > The obvious but possibly wrong way to fix this would be to change the
> > calls to hpsb_get_tlabel() to check in_atomic() instead of
> > in_interrupt().
>
> This is fixed in the SVN repo now. I'll push to Linus soon.
For what this is worth, I'm still seeing it in -test2. Maybe I need to swit=
ch=20
to subversion :-(

Brad
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.7 (GNU/Linux)

iD8DBQE/Jmh1W6pHgIdAuOMRAl6DAJ0XCfBMcEU6eRMKSO0/CVV9R3ALMACgjU3/
HsQhNtAPo2HBRAWkHiJY4aM=3D
=3D7dFz
-----END PGP SIGNATURE-----



