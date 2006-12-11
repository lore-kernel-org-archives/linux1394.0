Date: Mon, 11 Dec 2006 13:48:26 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: [ANNOUNCE] New firewire stack
Message-ID: <20061211124826.GB555@ingate.macqel.be>
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
Mime-Version: 1.0
In-Reply-To: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?iso-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

That's good news; does it also fix the following design issue :

http://sourceforge.net/mailarchive/message.php?msg_id=3D14600933

included here also as the above page currently does not render correctly in
my browser.

Philippe
---------------------------------------------------------------------------
Subject: valgrind and raw1394
To: linux1394-devel@lists.sourceforge.net
Date: Thu, 26 Jan 2006 09:22:48 +0100 (CET)

Hi all,

Valgrind is a powerful tool to debug memory leaks and accesses to uninitial=
ised
memory and probably other things too.

I just spent one day using valgrind trying to debug a possible problem
in libdc1394 or in my application to eventually discover it is a design
bug in the raw1394 interface.

First, here is what valgrind said :

=3D=3D6205=3D=3D Conditional jump or move depends on uninitialised value(s)
=3D=3D6205=3D=3D    at 0x1C214262: GetConfigROMTaggedRegister (dc1394_contr=
ol.c:740)
=3D=3D6205=3D=3D    by 0x1C214D63: dc1394_get_camera_info (dc1394_control.c=
:1234)
=3D=3D6205=3D=3D    by 0x1C2143D1: dc1394_get_camera_nodes (dc1394_control.=
c:803)

Actually, the "uninitialised" value, was a value obtained by `raw1394_read'.

When one looks at the source of `raw1394_read', one sees that libraw1394
effectively does not read into the `buffer' parameter and does not assign
any value to the `buffer' parameter of raw_read.  So valgrind is right.

Actually. the `buffer' is filled INDIRECTLY by a `read' system-call !!!!!
I explain : the system call

	if (read(handle->fd, &req, sizeof(req)) < 0)

at libraw1394-1.2.0/src/eventloop.c:40

does not only fill `req', but fills also an unrelated buffer whose address
was given in a previous `write' system-call !!!

This confuses valgrind, as it does not comply with the POSIX definition
of the read system-call.   This could perhaps also crash the kernel if
an invalid address was given (I did not try that).

Below is a temporary hack to calm valgrind.

Philippe

--- libraw1394-1.2.0/src/readwrite.cbk	2004-11-11 00:39:00.000000000 +0100
+++ libraw1394-1.2.0/src/readwrite.c	2006-01-26 09:00:17.000000000 +0100
@@ -47,6 +47,17 @@
         req.length =3D length;
         req.recvb =3D ptr2int(buffer);
=20
+	/* The actual read into buffer happens indirectly in the
+	** read syscall to req (see raw1394_loop_iterate in src/eventloop.c
+	** & linux/drivers/ieee1394/raw1394.c.
+	** This is ugly and defeats valgrind's checking because it does
+	** not see any instruction or system call modifying buffer.
+	** As a temporary workaround for valgrind, fill the buffer here.
+	** A proper fix would be to change the libraw1394/driver interface
+	** to e.g. request an explicit read to fill the buffer when needed.
+	** 2006-01-23 phdm@localhost
+	*/
+	memset(buffer, 0, length);
         return (int)write(handle->fd, &req, sizeof(req));
 }
=20
--- libraw1394-1.2.0/src/eventloop.cbk	2004-11-11 00:49:24.000000000 +0100
+++ libraw1394-1.2.0/src/eventloop.c	2006-01-23 13:37:59.000000000 +0100
@@ -32,6 +32,11 @@
         struct raw1394_request req;
         int retval =3D 0, channel;
=20
+	/*
+	** This does not only fill req, but also the buffer of length
+	** req.length pointed by req.recvb in the answer.
+	** I doubt that is POSIX-compliant phdm@localhost 2006-01-23
+	*/
         if (read(handle->fd, &req, sizeof(req)) < 0) {
                 return -1;
         }

----------------------------------------------------------------------------
On Tue, Dec 05, 2006 at 10:46:08AM -0500, Kristian H=F8gsberg wrote:
> Hi,
>=20
> I meant to Cc linux1394-devel and linux1394-user on this announcement,
> but it slipped my mind:
>=20
>   http://lkml.org/lkml/2006/12/5/7
>=20
> It's a new, small firewire stack, written with focus on simplicity and
> correctness.
>=20
> cheers,
> Kristian
>=20
> -------------------------------------------------------------------------
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to share y=
our
> opinions on IT & business topics through brief surveys - and earn cash
> http://www.techsay.com/default.php?page=3Djoin.php&p=3Dsourceforge&CID=3D=
DEVDEV
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

--=20



