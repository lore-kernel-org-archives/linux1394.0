Subject: Re: video hanging
MIME-Version: 1.0
Message-ID: <OF53446E6C.5F0D5096-ONC1256DD5.0026ABF4-C1256DD5.00272C34@gom.com>
From: T.Evers@gom.com
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  4 23:12:03 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: pat leang <pkleang@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-devel-admin@lists.sourceforge.net

dc1394_dma_unlisten(handle, &camera0); is the one you need.
register it as an atexit_handler or signal handler and it will be called=20
upon process termination except from SIGKILL

rmmod video1394
and insmod it again are in my opinion the only way to free the iso-channel=
=20
allocation again in case the above fails.

--=20
Mit freundlichen Gr=FC=DFen,
Dipl.-Ing. Tim Evers
GOM mbH
Braunschweig, Deutschland=20
(www.gom.com)



