Message-ID: <457B3AAE.60203@s5r6.in-berlin.de>
Date: Sat, 09 Dec 2006 23:37:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: iso resource allocation (was Re: [ANNOUNCE] New firewire stack)
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>	<1165474007.20144.23.camel@pisces.mit.edu>
	<59ad55d30612090848nda83389t77262f858bfc7000@mail.gmail.com>
In-Reply-To: <59ad55d30612090848nda83389t77262f858bfc7000@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> On 12/7/06, David Moore <dcm@mit.edu> wrote:
>> A second major shortcoming of the current API has to do with IRM
>> allocation.  Right now, if a program allocates an ISO channel and
>> bandwidth, and the program shuts down uncleanly, those resources will
>> remain allocated unless forcibly removed later.  I'd like the kernel to
>> provide these IRM allocation functions to applications, so that if the
>> application dies, the kernel will make sure that the resources are freed
>> on the application's behalf.
>=20
> I've been thinking about this too, and I also think this is something
> we may need to handle in the kernel.  On the other hand, if the kernel
> just issued a bus reset when an application released the device
> handle, those resources would be freed automatically.

IMO bus resets should only be issued
 - if the local ROM was changed,
 - if the local node is bus manager or IRM and has to issue the bus
   reset in this role as mandated by the spec.

*If* you are going to centralize _resource allocation_, then centralize
also _resource re-allocation_ and _de-allocation_. But don't misuse
bus resets as a shortcut iso resource deallocation. That would be very
uncooperative.

BTW, such a request or proposal has been made at least once before ---
maybe this time someone actually submits a detailed design or code...?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- -=3D--=3D
http://arcgraph.de/sr/



