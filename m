Subject: Re: sendiso and ohci hangs.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <JLEJKDDDJJPLMPDKAIMOEEPECAAA.kuebler@ira.uka.de>
References: <JLEJKDDDJJPLMPDKAIMOEEPECAAA.kuebler@ira.uka.de>
Message-Id: <1037832505.6707.196.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 14:57:06 2002
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Carsten =?ISO-8859-1?Q?K=FCbler?= <kuebler@ira.uka.de>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-11-20 at 11:01, Carsten K=FCbler wrote:
>=20
> how can I use iso transmission?
>=20
We have had a lot of problems with the existing raw1394-based iso
transmission, and no one has been willing to really put any support
behind because we have been resorting to other modules for streaming
transmissions like video1394, dv1394, and amdtp. Therefore, practically
speaking, you can consider the old raw1394_iso_write deprecated.

We now have a new API termed "rawiso" in subversion versions of ieee1394
and libraw1394. For these you will find active developers and supporters
including myself. I myself have been successfully using it for mpeg2-ts
transmission. I am having an issue with DV, but it worked for the main
rawiso developer. DV reception is working for me, and I plan to work on
mpeg reception tomorrow; it should be easy.

The examples for these were posted to the list, and I can send them to
you if this is your application area. If not, then I don't have generic
sender and getter examples yet.






