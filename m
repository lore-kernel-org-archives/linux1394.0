Message-ID: <533df3cf05072812027bc902e1@mail.gmail.com>
From: Michal Porzuczek <mporzuczek@gmail.com>
Reply-To: Michal Porzuczek <mporzuczek@gmail.com>
Subject: A few questions about Libraw1394
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 28 12:09:20 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, I'm new to doing anything hardware based like this and I just have
a question.

I have recently obtained the control commands for a camera with which
I wish to communicate through firewire.

Here's an example of what I have:

Set IR Sensitivity
a) command Message:
Code      Length  Mode    Cks.
0x0F11   0X007  0x####   0x##
Parameter - mode to be set: 0x0001 =3D On, 0x0000 =3D Off

b) response Message:
Code      Length  Mode    Cks.
0x0F91   0X007  0x####   0x##

c) Failure/Warning Message:
Code      Length  Mode            Cks.
0x0FD1   0X009  0x########   0x##

The camera communicates asyncronously, now I'm not sure if I'm
oversimplifying this or not but in order to say in this case change
the IR Sensitivity, do I just have to do a raw1394_write with the
command message and then do a raw1394_read and compare it to the
response Message to make sure the command was passed? Or is this a lot
more complicated then I'm making it out to be?

Thanks a lot for the help,

Michal



