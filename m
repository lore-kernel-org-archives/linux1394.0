From: Brad Hards <bhards@bigpond.net.au>
Subject: Re: Announce: Nosy, pcilynx based IEEE1394 sniffer
In-reply-to: <3F30083B.2030203@bitplanet.net>
Message-id: <200308060654.09937.bhards@bigpond.net.au>
MIME-version: 1.0
References: <3F30083B.2030203@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  5 13:56:07 2003
Content-type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On Wed, 6 Aug 2003 05:40 am, Kristian Hogsberg wrote:
> Hi all,
>
> I've had this driverlet (I know, it's not a word) lying around for some
> months now, and the recent discussion of IEEE1394 sniffing prompted me
> to eventually release it.  Nosy is a driver I've written for the PCILynx
> IEEE1394 chipset, which puts the card into snoop-mode and then lets
> userspace read out the snooped data. Also, I've written a small
> userspace program, dump, that decodes and prints the packets it reads.
> Taken together, these two can be used as a simple, but definitely
> usable, IEEE1394 packet sniffer.  The gotcha is that you need to have a
> PCILynx based IEEE1394 card, which can be difficult to get.
>
> Source code, "screen shots" and more at: http://bitplanet.net/nosy
Nice. 
Instead of writing your own GUI, it might be easier to adapt something like 
Ethereal (http://www.ethereal.com), which has a lot of the hard stuff done. 
There are a couple of options for how the interface between the kernel and 
the application proper could be done - interface it into libpcap, or use a 
custom Ethereal library (wiretip). Probably the latter makes more sense.
If this is of interest, drop on over to ethereal-dev@ethereal.com

Also, would libraw1394 allow us to snoop all the traffic to or from  _the host 
node_?

Brad
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.7 (GNU/Linux)

iD8DBQE/MBlxW6pHgIdAuOMRAtw7AJ9FlSqDtedKHJC6eliRX21Y3TwKTwCeL+IH
IHf7pf6m9YgE2bgayx2jqGI=
=owaO
-----END PGP SIGNATURE-----



