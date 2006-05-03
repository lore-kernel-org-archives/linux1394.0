Message-ID: <4458AF6E.6010000@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] sample rate
References: <443C3C3F.9060402@monom.org> <444BCF08.2090800@monom.org> <200605030027.32498.wagi@monom.org> <44587D46.8070907@s5r6.in-berlin.de>
In-Reply-To: <44587D46.8070907@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  3 06:27:04 2006
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: freebob-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Daniel Wagner wrote:
>>   6. AV/C operations (p13)
>>
>>   AV/C commands transmitted by a controller and the associated=20
>>   response(s) returned by the target are called an AV/C transaction.=20
>>   An AV/C transaction consists of one AV/C command frame addressed to th=
e=20
>>   target=E2=80=99s FCP_COMMAND register and zero or more AV/C response
>>   frames addressed to the controller=E2=80=99s FCP_RESPONSE register. Un=
less=20
>>   stated otherwise within individual command descriptions, it is assumed
>>   that at least one response will be returned.
>>
>>   (AV/C Digital Interface Command Set General Specification, Rev 3.0)
>=20
> In other words, an AV/C transaction with AV/C response(s) consists of 2
> (or more) IEEE 1394 transactions, right?
>=20
> A =3D controller node, B =3D target node
>=20
>     A -> 1394 write request subaction -> B   |=3D AV/C request
>     A <- 1394 write response subaction <- B  |
>     A <- 1394 write request subaction <- B      |=3D AV/C response
>     A -> 1394 write response subaction -> B     |
>=20
> or
>=20
>     A -> 1394 write request subaction -> B   |=3D AV/C request
>     A <- 1394 write response subaction <- B  |
>     A <- 1394 write request subaction <- B      |=3D AV/C response 1
>     A -> 1394 write response subaction -> B     |
>     A <- 1394 write request subaction <- B    |=3D AV/C response 2
>     A -> 1394 write response subaction -> B   |
>=20
> The last two 1394 transactions could actually be interleaved if A isn't
> responding immediately.
>=20
> (And an AV/C transaction without AV/C response is of course a single
> 1394 transaction.)

Yes, at least that's what I understand from the specification.

> Well, I don't know what libavc1394 is doing internally. But in the end
> the controlling application should obviously have an FCP handler
> registered with the controller's kernel _before_ any request is sent to
> the target. At least if responses are expected.

libavc1394 does followings (simplified):
   - application calls avc1394_transaction_block
     - avc1394_transaction_block registers fcp_handler
     - send command
     - waits for response (handles INTERIM messages)
     - unregisters fcp_handler
     - avc_transaction_block returns

So there is not all the time a fcp_handler registered. This is why the=20
debug build worked. The second response was lost. But the release build=20
had already a new fcp_handler register which got the second response.

> Anyway, I take it from your other post that this issue is resolved...

Yep, I know how to circumstance the two response problem. But the=20
problem with the more than one response problem remains. I assume that=20
there are not many devices which depend on this behavior.

> [from the other post:]
>> The request I send to the device is not addressed correctly. I am=20
>> sending a signal source to the music subunit and the unit and the music=
=20
>> subunit answer this request. This is a bug in the firmware.
>=20
> Are you sure this is a firmware bug? Does the AV/C spec explicitly
> forbid this?

Yes, I have checked with our AV/C guru and he admitted that this is a=20
bug. I have addressed with my request the subunit which response=20
correctly with 'not implemented' but also the unit response to the=20
command. Normally this command should only addressed to the unit and not=20
to the subunit. Through my wrong understanding I discovered this bug in=20
the firmware. Well, bad luck.

On the other hand this is a legal behavior according the spec though not=20
very clever in my opinion. How do you know when the last response has=20
arrived? libavc1394 is not designed to handle this situation. As long no=20
manufacture uses this feature there is no problem.

daniel




