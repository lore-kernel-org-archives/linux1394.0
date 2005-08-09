Message-ID: <533df3cf050809064860636df9@mail.gmail.com>
From: Michal Porzuczek <mporzuczek@gmail.com>
Subject: Some Questions about Libraw1394 Please Help
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  9 11:57:48 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have previously posted but got no reply. I'm new to using libraw1394
and I have some inquiries about how it works.

I have a camera for which I need to program various commands, like
when to start recording etc.
I need to send messages in the form:

Command         Message Length       Data                                 C=
hksum
0x01 0x01         0x0A 0x00                0x00 0xFF 0xFF 0x00 0x00   0x0A

First of all I'd like to know how I can structure this into the
quadlet_t variable type.

Furthermore, I was wondering by which method I should send the
messages. They have to transmitted asyncronously. Do I use
raw1394_write, raw1394_read, or raw1394_async_send. In the
raw1394_write and raw1394_read what do I put as the node and node
address? Is the node just the node I get when I do
raw1394_get_local_id?

Any help would be much appreciated, I have the camera on loan for a
one week so it would be nice to test it out but I really do not know
where to start with this library.

Thanks a lot in advance.

Michal



