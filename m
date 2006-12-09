Message-ID: <457B3C9A.7000809@s5r6.in-berlin.de>
Date: Sat, 09 Dec 2006 23:45:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso resource allocation (was Re: [ANNOUNCE] New firewire stack)
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>	<1165474007.20144.23.camel@pisces.mit.edu>
	<59ad55d30612090848nda83389t77262f858bfc7000@mail.gmail.com>
	<457B3AAE.60203@s5r6.in-berlin.de>
In-Reply-To: <457B3AAE.60203@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
>> On the other hand, if the kernel
>> just issued a bus reset when an application released the device
>> handle, those resources would be freed automatically.
...
> don't misuse bus resets as a shortcut iso resource deallocation.
...

PS: Sorry in case I misunderstood you. Of course, if there was a bus
reset issued e.g. because there were also ROM entries freed which were
associated with that file handle, then this is a fine shorthand for
iso resource deallocation.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- -=3D--=3D
http://arcgraph.de/sr/



