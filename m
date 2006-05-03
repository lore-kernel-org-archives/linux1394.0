Message-ID: <44587D46.8070907@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] sample rate
References: <443C3C3F.9060402@monom.org> <444BCF08.2090800@monom.org> <200605030027.32498.wagi@monom.org>
In-Reply-To: <200605030027.32498.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  3 02:54:04 2006
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: freebob-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Daniel Wagner wrote:
>   6. AV/C operations (p13)
>=20
>   AV/C commands transmitted by a controller and the associated=20
>   response(s) returned by the target are called an AV/C transaction.=20
>   An AV/C transaction consists of one AV/C command frame addressed to the=
=20
>   target=E2=80=99s FCP_COMMAND register and zero or more AV/C response
>   frames addressed to the controller=E2=80=99s FCP_RESPONSE register. Unl=
ess=20
>   stated otherwise within individual command descriptions, it is assumed
>   that at least one response will be returned.
>=20
>   (AV/C Digital Interface Command Set General Specification, Rev 3.0)

In other words, an AV/C transaction with AV/C response(s) consists of 2
(or more) IEEE 1394 transactions, right?

A =3D controller node, B =3D target node

    A -> 1394 write request subaction -> B   |=3D AV/C request
    A <- 1394 write response subaction <- B  |
    A <- 1394 write request subaction <- B      |=3D AV/C response
    A -> 1394 write response subaction -> B     |

or

    A -> 1394 write request subaction -> B   |=3D AV/C request
    A <- 1394 write response subaction <- B  |
    A <- 1394 write request subaction <- B      |=3D AV/C response 1
    A -> 1394 write response subaction -> B     |
    A <- 1394 write request subaction <- B    |=3D AV/C response 2
    A -> 1394 write response subaction -> B   |

The last two 1394 transactions could actually be interleaved if A isn't
responding immediately.

(And an AV/C transaction without AV/C response is of course a single
1394 transaction.)

> The problem which I see is that libavc1394 sends a request and waits for=
=20
> exactly one response. Depending on the order of execution of the kernel=20
> events/threads and userland thread libavc1394 has no fcp_handler installe=
d=20
> for the second response or it has already the next one installed. In the=
=20
> first case, the response is lost. In the second case a handler is install=
ed=20
> and gets the wrong response!

Well, I don't know what libavc1394 is doing internally. But in the end
the controlling application should obviously have an FCP handler
registered with the controller's kernel _before_ any request is sent to
the target. At least if responses are expected.

Anyway, I take it from your other post that this issue is resolved...

[from the other post:]
> The request I send to the device is not addressed correctly. I am=20
> sending a signal source to the music subunit and the unit and the music=20
> subunit answer this request. This is a bug in the firmware.

Are you sure this is a firmware bug? Does the AV/C spec explicitly
forbid this?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- -=3D-=3D ---=3D=3D
http://arcgraph.de/sr/



