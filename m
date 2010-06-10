Message-ID: <4C10AE8D.5040408@ladisch.de>
Date: Thu, 10 Jun 2010 11:21:17 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Broadcasts?
References: <4C0CDAAF.7080408@ladisch.de> <4C0EA265.3000009@s5r6.in-berlin.de>
	<4C0F49E7.5070805@ladisch.de> <4C0FA214.6010904@s5r6.in-berlin.de>
In-Reply-To: <4C0FA214.6010904@s5r6.in-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> A pro pos per-transaction timeout:  While the spec tells us when the
> timeout period of a transaction begins and that the value of
> Split_Timeout controls the length of this period, it ( =3D IEEE 1394) does
> not tell us what to do if the value of Split_Timeout changes while a
> transaction is in flight.  But at least IEEE 1212 has something to say
> about this:  "Updates of a node's SPLIT_TIMEOUT register while split
> transactions are active may have undesirable side effects."  :-)
>=20
> Which split timeout to choose for a write transaction to Split_Timeout
> itself?

IEEE 1212 says about the NODE_IDS register:
| If the applicable bus standard permits all or part of node_ID to be
| modified, the affected node shall delay the return of a transaction
| response until all visible effects of the write are complete.

I didn't find similar requirements for any other register or for writes
in general, so implementations are free to choose.

The "undesirable side effects" are probably things like cancelling or
reinitializing all transaction timers.  This means that in theory, the
BM should not update SPLIT_TIMEOUT when it's likely that other nodes are
doing transactions, such as after a bus reset.  :-(

> Clemens Ladisch wrote:
>> Stefan Richter wrote:
>>> Besides, how hard is a Bus Manager supposed to try to keep
>>> Split_Timeout uniform across the bus?
>>=20
>> The language in the spec doesn't leave much choice:
>> | The bus manager, if present, shall insure that all nodes on the bus
>> | have identical values in their SPLIT_TIMEOUT registers.
>=20
> Which doesn't fully answer the question.  Is the bus manager supposed to
> frequently poll Split_Timeout from all nodes?  Surely not.

The sentence above seems to be all that IEEE 1394 has to say.  All the
other places that enumerate what the BM has to do (like 8.4.2.5) do not
mention SPLIT_TIMEOUT.

The following test specification (from TA 2002005) assumes that the
BM checks this directly after a bus reset:
| * Set the Tester node's SPLIT_TIMEOUT registers to a value that is
|   different from IUT's  [IUT =3D Implementation Under Test]
| * Initial a bus reset
|   [IUT becomes BM]
| * Read IUT=E2=80=99s SPLIT_TIMEOUT register
| * Read the Tester=E2=80=99s SPLIT_TIMEOUT register
| * Are the IUT=E2=80=99s and Tester=E2=80=99s SPLIT_TIMEOUT register value=
s consistent?
| * If you answered =E2=80=9CNo=E2=80=9D to BM57, IUT failed to make the SP=
LIT_TIMEOUT
|   value for all node consistent. FAILURE

> How to read Split_Timeout?  It is two quadlets wide, but only quadlet
> reads are required by IEEE 1212 to be implemented, and I am not aware of
> any different requirement in IEEE 1394.  Hence, atomic reads are not
> supported by the spec.  So, if it cannot be read atomically, you
> ultimately cannot know for certain what the value on a given node is at
> any moment.
>=20
> When to read Split_Timeout?  It can be changed on any node, any time,
> without the BM having a chance to notice.  Another reason why the BM or
> any node at all cannot know what the value of Split_Timeout on a given
> node is.

If the BM unilaterally decides on a new value, it doesn't need to read
from other nodes.

> What value of Split_Timeout to choose for propagation over the bus?

The spec leaves this open.

Nodes must support all legal values, including the default minimum one,
so the BM could choose any one.

> How to write Split_Timeout?  Again, atomic writes are not supported by
> the spec.  Plus, there is your initial question regarding unicast write
> vs. broadcast write, and the thing with disturbance of active
> transactions mentioned above.

Well, the BM could set the dreq bit of all other nodes before making its
own writes.  ;-)
(I'm sure there is some device that actually implements dreq ...)

> To conclude:
>=20
>   - It is hard (in theory impossible) for the BM to ensure a uniform
>     Split_Timeout across all nodes.

But I think it should at least try.

>> For nodes that actually implement the register,
>=20
> (According to the spec, all transaction capable nodes --- which in
> practice equals _all_ 1394 nodes with a link layer --- are required to
> implement it.

I have a device with a read-only SPLIT_TIMEOUT register.

>> having bus-wide
>> consistent values is required to detect timeouts correctly.
>=20
> Indeed.  And in face of the above mentioned points that are glossed over
> in the specs, the best way to ensure consistent Split_Timeout is to
> never change it from its initial value. ;-)

But when somebody else has changed it on one node, the BM has to do
something about it.

And in practice, FFADO needs to change it when talking to some devices.
If there is a BM implementation that tries to conform to the spec or
at least to pass the test suite, then FFADO's change might be reverted
after the next bus reset.


Determining the desired SPLIT_TIMEOUT value (and optimizing asynchronous
priority arbitration by setting PRIORITY_BUDGET) are clearly policy, not
mechanism, so this should be done from userspace.  So how about adding
some kind of notification that gets triggered after bus reset when the
Linux node is BM?


Regards,
Clemens



