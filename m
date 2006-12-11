Message-ID: <457D999C.50904@s5r6.in-berlin.de>
Date: Mon, 11 Dec 2006 18:47:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
	<20061211124826.GB555@ingate.macqel.be>
In-Reply-To: <20061211124826.GB555@ingate.macqel.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Philippe De Muyter wrote:
> Subject: valgrind and raw1394
> To: linux1394-devel@lists.sourceforge.net
> Date: Thu, 26 Jan 2006 09:22:48 +0100 (CET)
[...]
> First, here is what valgrind said :
> 
> ==6205== Conditional jump or move depends on uninitialised value(s)
> ==6205==    at 0x1C214262: GetConfigROMTaggedRegister (dc1394_control.c:740)
> ==6205==    by 0x1C214D63: dc1394_get_camera_info (dc1394_control.c:1234)
> ==6205==    by 0x1C2143D1: dc1394_get_camera_nodes (dc1394_control.c:803)
> 
> Actually, the "uninitialised" value, was a value obtained by `raw1394_read'.
> 
> When one looks at the source of `raw1394_read', one sees that libraw1394
> effectively does not read into the `buffer' parameter and does not assign
> any value to the `buffer' parameter of raw_read.

Of course it does not. AFAIR (I am too lazy to check the details in the
raw1394 driver code), the raw1394 kernel driver copies the contents of a
kernel-internal DMA buffer to the userspace buffer --- after the
transaction and DMA finished.

> So valgrind is right.

Not entirely, see below.

> Actually. the `buffer' is filled INDIRECTLY by a `read' system-call !!!!!
> I explain : the system call
> 
> 	if (read(handle->fd, &req, sizeof(req)) < 0)
> 
> at libraw1394-1.2.0/src/eventloop.c:40
> 
> does not only fill `req', but fills also an unrelated buffer whose address
> was given in a previous `write' system-call !!!

The write system call tells the kernel to initiate the transaction, and
how to carry it out. The read system call blocks until the local
hardware got the response from the remote hardware and the kernel copied
that response into the userspace buffer.

In a way, neither the write system call nor the read system call fill in
the buffer. (OK, I'm not sure if the copy-to-user operation is perhaps
done in the context of the process which does the read system call; but
it's not really important.) There is a desired side-effect happening
alongside the write()/read() pair.

I can't tell whether this violates any established semantics of the
read() system call. Is it forbidden for read() to have a side-effect?
You have to deal with DMA somehow.

...
> Below is a temporary hack to calm valgrind.
...
> +++ libraw1394-1.2.0/src/readwrite.c	2006-01-26 09:00:17.000000000 +0100
> @@ -47,6 +47,17 @@
...
> +	memset(buffer, 0, length);

Initialization is unnecessary and ineffective, apart from blinding
valgrind. You shut valgrind up but you don't fix what valgrind is trying
to point out in a misleading wording. (Because as it is, valgrind can't
know better to choose a correct wording.) The fix is that an application
program has to treat the contents of the buffer as external input, i.e.
check the validity of the buffer. The checks have to happen if and when
raw1394_read finished successfully, and the kind of checks are specific
to the protocol and application. Valgrind should rather be made aware
that the buffer is "volatile" memory.

I suppose I am telling you nothing new.

Nevertheless, I too am curious if/how Kristian wants to take a different
approach. AFAIR of his announcements, he wants to use memory mapped
buffers, i.e. get rid of a memory copy. But this will not change the
situation regarding the volatility of the buffer per se --- only the
copy-to-user gets out of the picture. If so, then valgrind might be
doubly confused since instead of the CPU, the host controller device
writes to the buffer.
-- 
Stefan Richter
-=====-=-==- ==-- -=-==
http://arcgraph.de/sr/



