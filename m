Message-ID: <496E111A.9010808@s5r6.in-berlin.de>
Date: Wed, 14 Jan 2009 17:21:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] lib/idr.c: Zero memory properly in idr_remove_all
References: <1231571060.3538.18.camel@localhost.localdomain>	
	<49686465.70501@s5r6.in-berlin.de>	
	<20090110011557.9d94e111.akpm@linux-foundation.org>	
	<496872E0.9030007@s5r6.in-berlin.de>	
	<1231773620.6365.21.camel@gaara.bos.redhat.com>	
	<496B9FC7.3090108@colorfullife.com>	
	<1231792712.6365.31.camel@gaara.bos.redhat.com>	
	<496BAD1C.5060201@colorfullife.com>	
	<20090113144802.39dc4c23.akpm@linux-foundation.org>
	<1231942990.8542.7.camel@gaara.bos.redhat.com>
In-Reply-To: <1231942990.8542.7.camel@gaara.bos.redhat.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: Manfred Spraul <manfred@colorfullife.com>, dcm@acm.org, linux-kernel@vger.kernel.org, paulmck@us.ibm.com, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, Nadia.Derbey@bull.net

Kristian H=F8gsberg wrote:
> On Tue, 2009-01-13 at 14:48 -0800, Andrew Morton wrote:
>> What do we think of just removing the constructor and using
>> kmem_cache_zalloc()?
>=20
> We still need to zero out the idr_layer before returning it to the idr's
> internal free list.

I think so too.  But a more robust solution would IMO be to initialize
an idr_layer /before/ use, not /after/ use.  Will send a patch later.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D ---=3D -=3D=3D=3D-
http://arcgraph.de/sr/



