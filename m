Message-ID: <4C1169A3.90001@s5r6.in-berlin.de>
Date: Fri, 11 Jun 2010 00:39:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Broadcasts?
References: <4C0CDAAF.7080408@ladisch.de> <4C0EA265.3000009@s5r6.in-berlin.de>
	<4C0F49E7.5070805@ladisch.de> <4C0FA214.6010904@s5r6.in-berlin.de>
	<4C10AE8D.5040408@ladisch.de>
In-Reply-To: <4C10AE8D.5040408@ladisch.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Is the bus manager supposed to
>> frequently poll Split_Timeout from all nodes?  Surely not.
[...]
> The following test specification (from TA 2002005) assumes that the
> BM checks this directly after a bus reset:
> | * Set the Tester node's SPLIT_TIMEOUT registers to a value that is
> |   different from IUT's  [IUT =3D Implementation Under Test]
> | * Initial a bus reset
> |   [IUT becomes BM]
> | * Read IUT=E2=80=99s SPLIT_TIMEOUT register
> | * Read the Tester=E2=80=99s SPLIT_TIMEOUT register
> | * Are the IUT=E2=80=99s and Tester=E2=80=99s SPLIT_TIMEOUT register val=
ues consistent?
> | * If you answered =E2=80=9CNo=E2=80=9D to BM57, IUT failed to make the =
SPLIT_TIMEOUT
> |   value for all node consistent. FAILURE

This only requires that the values are consistent.  It doesn't have to
be the value that the tester chose.  I.e. the test spec is not of any
more help than the 1394 spec, unsurprisingly.

Seem that anybody who wants to actually use Split_Timeout for a real
purpose either needs to hope that the bus manager does not notice or
needs to deploy a bus manager implementation that is known to stay out
of the way.

[...]
> And in practice, FFADO needs to change it when talking to some devices.
> If there is a BM implementation that tries to conform to the spec or
> at least to pass the test suite, then FFADO's change might be reverted
> after the next bus reset.

(Because bus manager behaviour is under-specified.  They could have
added a clause that says that if the bus manager receives a write to
Split_Timeout, it shall take that value and propagate it to the rest of
the bus.)

> Determining the desired SPLIT_TIMEOUT value (and optimizing asynchronous
> priority arbitration by setting PRIORITY_BUDGET) are clearly policy, not
> mechanism, so this should be done from userspace.  So how about adding
> some kind of notification that gets triggered after bus reset when the
> Linux node is BM?

Not necessary.  Just let FFADO continue what it is doing, i.e. just set
the local node's Split_Timeout.  *If* somebody finds out that there is
an over-eager bus manager that reverts FFADOs timeout --- but the
likelihood of that is zero --- then the user could use a tool that sets
the remote BMs abdicate flag, resets the bus, and sets the desired
timeout again.  (Can be a shell script based on firecontrol.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D- -=3D-=3D-
http://arcgraph.de/sr/



