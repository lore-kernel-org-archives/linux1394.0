Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: Implementing a SBP2 device on Linux
Date: Fri, 18 Jan 2008 07:27:17 -0500
Message-ID: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
In-Reply-To: <478F8AA0.4070607@s5r6.in-berlin.de>
References: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8A@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
	<478F8AA0.4070607@s5r6.in-berlin.de>
From: "John Bowen" <jbowen@BlackbirdTech.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

Stefan,

What did you use for your disk image in endpoint.conf?  Does it really
need an image or can I create say a 1GB file that is all zeros and let
the target set up the partitions and format it?

Thanks,
John

-----Original Message-----
From: Stefan Richter [mailto:stefanr@s5r6.in-berlin.de]=20
Sent: Thursday, January 17, 2008 12:05 PM
To: John Bowen
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: Implementing a SBP2 device on Linux

John Bowen wrote:
> I've read a few posts about how Oracle implemented an SBP2 device, but
> have not been able to find any link to where their subversion
repository
> is.

Oracle's SBP-2 target implementation is called "Endpoint".  You find the
link at wiki.linux1394.org.

> Has anyone downloaded, built and tested this code?

Yes.  I for example tried it a while ago.

> I'd like to implement an SBP2 type device on a Linux system that when
> connected to another system, appears as a SBP2 disk.  Recommendations?
> I've got the T10 1155D SBP2 spec.

You can simply take Endpoint as is, or modify it to your heart's
content.  You can also redistribute it since it is GPL licensed.

Note, there is a generic SCSI target framework (called tgt) which can be
used to implement transport-layer target drivers for any kinds of
transport protocols.  AFAIU such drivers can be implemented in
kernelspace, userspace, or a mix of kernelspace and userspace.  A few
transport drivers for tgt already exist or are in the making.
http://stgt.berlios.de/

Endpoint is much older than tgt and hence doesn't use it.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--- ---=3D =3D---=3D
http://arcgraph.de/sr/



