From: "Cesar" <cdc.cdc@terra.com.br>
Subject: FW: Newbie question
Message-ID: <000401c43250$f9ff3100$0100a8c0@d20317.tjgo.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 20:29:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

It looks VERY interesting! I will check it out!

"The following sentence is true.
The preceding sentence is false."
                       -- A strange loop
=20
| Cesar Dantas de Castro
| Engenheiro de Computa=E7=E3o
| e-mails: cdc.cdc@terra.com.br
|             cesar@mpc.com.br
=20


-----Original Message-----
From: Bill Fink [mailto:billfink@mindspring.com]=20
Sent: ter=E7a-feira, 4 de maio de 2004 23:29
To: Cesar
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: Newbie question


On Tue, 4 May 2004, "Cesar" wrote:

> On  4 May, Cesar wrote:
> > maybe I could have the HD recording straight from the camera.
>=20
> I think there are AV/C recorders (or whatever acronym applies to these
> devices). But a usual SBP-2 disk could not do this. SBP-2 targets
> (disks) read from and write to the memory of initiators
> (PCs) by means of asynchronous transactions on request of commands=20
> asynchronously sent by the initiator, whereas a DV camera streams data

> by isochronous transactions.
>=20
> *** I thought that could be the case. Looking at libraw1394, I must
> give the receive functions a pointer to a memory location, so this=20
> means I can't send it right to the HD. But I was hoping there could be

> a work-around, because I know its possible. Maybe I don't have the=20
> right HD for this, as you pointed out...

I don't know if this would be helpful or not for your application, but
you might want to check out the Linux sendfile() call which allows you
to transfer data between file descriptors within the kernel without
copying it to and from user space.  Here's an excerpt from the sendfile
man page:

       This  call copies data between one file descriptor and another.
Either
       or both of these file descriptors  may  refer  to  a  socket
(but  see
       below).   in_fd  should  be  a  file  descriptor opened for
reading and
       out_fd should be a descriptor opened for writing.  offset is a
pointer
       to  a variable holding the input file pointer position from which
send-
       file() will start reading data.  When sendfile() returns, this
variable
       will  be set to the offset of the byte following the last byte
that was
       read.  count is the number of bytes to copy between file
descriptors.

       Because this copying is done within the  kernel,  sendfile()
does  not
       need to spend time transferring data to and from user space.

I haven't actually used sendfile() myself, but I ran across it a little
while ago, and thought it might be potentially useful.

						-Bill






