From: Daniel Wagner <wagi@monom.org>
Subject: Re: [Freebob-devel] sample rate
References: <443C3C3F.9060402@monom.org> <444BCF08.2090800@monom.org>
In-Reply-To: <444BCF08.2090800@monom.org>
MIME-Version: 1.0
Message-Id: <200605030027.32498.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  2 15:28:02 2006
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: freebob-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> Unfortunately, I have found another problem:

I think I have identified the source of the problem. As it seems the device=
=20
sends two AV/C responses to the one request! I'm not sure if the device=20
behaves correctly but unfortunately the standard allows this:

  6. AV/C operations (p13)

  AV/C commands transmitted by a controller and the associated=20
  response(s) returned by the target are called an AV/C transaction.=20
  An AV/C transaction consists of one AV/C command frame addressed to the=20
  target=E2=80=99s FCP_COMMAND register and zero or more AV/C response
  frames addressed to the controller=E2=80=99s FCP_RESPONSE register. Unles=
s=20
  stated otherwise within individual command descriptions, it is assumed
  that at least one response will be returned.

  (AV/C Digital Interface Command Set General Specification, Rev 3.0)

The problem which I see is that libavc1394 sends a request and waits for=20
exactly one response. Depending on the order of execution of the kernel=20
events/threads and userland thread libavc1394 has no fcp_handler installed=
=20
for the second response or it has already the next one installed. In the=20
first case, the response is lost. In the second case a handler is installed=
=20
and gets the wrong response!

For our upcoming release we can safely drop back to the old discovering cod=
e=20
which does not issue the 'dangerous' request. But I think we need some=20
solution for this problem.

Any ideas?

cheers,
daniel

ps: now you can call me hardcore printk debugger. :)



