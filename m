From: Brad Hards <bhards@bigpond.net.au>
Subject: Re: Announce: Nosy, pcilynx based IEEE1394 sniffer
In-reply-to: <20030806030216.GT500@phunnypharm.org>
Message-id: <200308061756.37432.bhards@bigpond.net.au>
MIME-version: 1.0
References: <3F30083B.2030203@bitplanet.net>
 <200308060654.09937.bhards@bigpond.net.au>
 <20030806030216.GT500@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  6 01:02:02 2003
Content-type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kristian Hogsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On Wed, 6 Aug 2003 13:02 pm, Ben Collins wrote:
> > > Source code, "screen shots" and more at: http://bitplanet.net/nosy
> >
> > Nice.
> > Instead of writing your own GUI, it might be easier to adapt something
> > like Ethereal (http://www.ethereal.com), which has a lot of the hard
> > stuff done. There are a couple of options for how the interface between
> > the kernel and the application proper could be done - interface it into
> > libpcap, or use a custom Ethereal library (wiretip). Probably the latter
s/wiretip/wiretap
> > makes more sense. If this is of interest, drop on over to
> > ethereal-dev@ethereal.com
>
> I'd paid money to see ieee1394 packets in ethereal :)
Nit: "will pay" or "have paid"?

OK, lets see what we can do. Is there an example of using libraw1394 to just 
print a hex dump of every packet that the host stack sees?

Brad

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.7 (GNU/Linux)

iD8DBQE/MLS1W6pHgIdAuOMRAl3GAKCacrlVnvU1bxp1+7ctjPhxFdgmOQCdFl0e
ua5FtgkY2AkfgIQLISX88cQ=
=aIxv
-----END PGP SIGNATURE-----



