Message-ID: <41A73B64.3090106@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: small patch to libraw1394
References: <23563.1092061515@www6.gmx.net> <1101408127.20915.28.camel@kino.dennedy.org>
In-Reply-To: <1101408127.20915.28.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 26 06:20:08 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
Cc: Dan Dennedy <dan@dennedy.org>, t-stop@gmx.de

Dan Dennedy wrote:
> Your patch is applied - will be in release 1.1.0. Thanks.

To the first part of the patch (memset(h->buffer, 0, HBUF_SIZE)): This 
patch definitly does not harm. But I do not see the situation where not 
initialising this buffer can cause troubles. And if it can cause 
troubles (maybe Matthias can point out some situation), we perhaps have 
to consider zeroing this buffer after every operation, where it has been 
used.

To the second part of the patch (removal of a loop): It took me quite 
some time to find out, that both pointers (pinf and khl) really point to 
the same location. Good catch. In fact the the change introduced in 128 
was not complete and left the loop, although the port info in now 
written directly into the function argument instead of the buffer. 
However, I am not sure, whether this change (introduced in revision 128) 
could be dangerous. It relies on the fact that struct raw1394_khost_list 
and struct raw1394_portinfo are the same. If there is a change in just 
one of both structs, we would have to switch back to the behaviour of 
revision 105 (khl is read into a buffer and then its components are 
copied to pinf).
Maybe we should at least add a comment pointing out this potential problem.

Manfred



