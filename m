Subject: a userspace ioctl dilemna
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1073511349.8161.21.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 13:37:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I have moved the popular userspace applications to the new ioctl scheme
since 2.6.0 is out and it is backwards compatible to 2.4.21 except for
one situation. Due to a type check in some distributed <asm/ioctl.h>,
the signature on VIDEO1394_TALK_QUEUE_BUFFER changed from

#define VIDEO1394_TALK_QUEUE_BUFFER 	\
	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
		sizeof (struct video1394_queue_variable))

in kernels 2.4.21 and 2.4.22, to

#define VIDEO1394_TALK_QUEUE_BUFFER 	\
	_IOW ('#', 0x16, size_t)

in kernels 2.6.0 (and 2.4.23?)

Does anyone know of a workaround to make this change compatible between
the two iterations, or if at all?





