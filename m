Subject: Re: latest svn commits fail quick on test program
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <251f9c45219c0838378f383a0385a8f3@key.net>
References: <163ec726baf19bf0145f7b7b2d9558b3@key.net>
	 <1119921026.19799.43.camel@kino.dennedy.org>
	 <1119927107.19799.53.camel@kino.dennedy.org>
	 <1119928926.19799.55.camel@kino.dennedy.org>
	 <1119931179.19799.70.camel@kino.dennedy.org>
	 <251f9c45219c0838378f383a0385a8f3@key.net>
Message-Id: <1120082086.25002.119.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 15:05:26 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-06-29 at 13:56 -0700, Travis Griggs wrote:
> I'd like to get a working system, with the parameters. I know that old 
> stuff works with this program, but intermittently dies. I've been 

I don't know what "old stuff" is; maybe a 2.4 kernel, which I did not
test? Like I said, I tested ieee1394 trunk revisions up to a year old on
kernel 2.6.12 all with the same behaviour.

> slinging various versions around for the last day or so. Just adding to 
> my confusion. I thought I'd try to remove some of the variability and 
> go to a stock Debian kernel. Debian "testing" has 2.6.11 now. With 157 
> of libraw, the lotsasend program I posted dies instantly.

Of course, because it prebuffers buf_packets.

> Dan, can you confirm that the lotsasend program as posted dies 
> regularly for you too? Across a variety of configurations? I think you 
> said that. But I want to confirm. Once upon a time, that program 
> happily traded data between 3 Linux configurations, 4 channels per.

Yes, but I know how to make it stop doing that if not a full explanation
for why at this time.

> I could trying all kind of version configurations to get the stuff to 
> sync up, and wrap my arms tightly around it if I find it, or at this 
> point, it just seems better to start building libraw with printfs in 
> it, using the latest kernel/driver.

I have a change in my working copy of ieee1394 trunk that will let you
use -1 for the prebuffer, and it will not fail to start. However, I have
hesitated to commit it because I wanted to find the root cause.

You can either apply the patch below, or simply use buf_packets-1 for
the prebuffer param on raw1394_iso_xmit_start(), or wait for me to
figure out the root cause.

Index: raw1394.c
===================================================================
--- raw1394.c   (revision 1289)
+++ raw1394.c   (working copy)
@@ -2475,9 +2475,12 @@
        if (copy_from_user(&upackets, uaddr, sizeof(upackets)))
                return -EFAULT;

-       if (upackets.n_packets > hpsb_iso_n_ready(fi->iso_handle))
+       if (upackets.n_packets >= fi->iso_handle->buf_packets)
                return -EINVAL;

+       if (upackets.n_packets >= hpsb_iso_n_ready(fi->iso_handle))
+               return -EAGAIN;
+
        /* ensure user-supplied buffer is accessible and big enough */
        if (!access_ok(VERIFY_WRITE, upackets.infos,
                        upackets.n_packets *
Index: iso.c
===================================================================
--- iso.c       (revision 1289)
+++ iso.c       (working copy)
@@ -242,14 +242,15 @@
        iso->xmit_cycle = cycle;

        if (prebuffer < 0)
-               prebuffer = iso->buf_packets;
+               prebuffer = iso->buf_packets - 1;
        else if (prebuffer == 0)
                prebuffer = 1;

-       if (prebuffer > iso->buf_packets)
-               prebuffer = iso->buf_packets;
+       if (prebuffer >= iso->buf_packets)
+               prebuffer = iso->buf_packets - 1;

        iso->prebuffer = prebuffer;





