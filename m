Message-ID: <45B7CD78.8010907@mit.edu>
Date: Wed, 24 Jan 2007 16:19:52 -0500
From: David Moore <dcm@MIT.EDU>
MIME-Version: 1.0
Subject: Re: In-tree version of new FireWire drivers available
References: <59ad55d30701231948u5f1e02d8x3d06553cb373e5be@mail.gmail.com>	<45B75FDB.1000004@joow.be>
	<59ad55d30701241245l7671af23w3e19a83621c6fb51@mail.gmail.com>
In-Reply-To: <59ad55d30701241245l7671af23w3e19a83621c6fb51@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, Pieter Palmers <pieterp@joow.be>, linux-kernel@vger.kernel.org

Kristian H=C3=B8gsberg wrote:

>  - Always allocate a page for headers and a page for the payload.

This method would not really be acceptable as a replacement for=20
video1394, since video buffers can often be many tens of megabytes.=20
Doubling the space requirement would be a big deal and may cause the=20
allocation to fail.

How about this solution:

Give userspace the option of specifying the exact size of the received=20
ISO packets.  If userspace provides this, you can allocate the dual=20
buffer descriptors appropriately.

If userspace does not know the exact size of the received ISO packets or=20
does not specify it, then use dual buffer descriptors for only the first=20
packet, and use regular buffer fill for the remaining packets.

I suggest this strategy because I can't think of an application that=20
needs all the packet headers, yet doesn't know the exact size of the=20
packet.  Is there such an application?

-David



