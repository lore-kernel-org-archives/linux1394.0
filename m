Message-ID: <4927ECC8.9030103@s5r6.in-berlin.de>
Date: Sat, 22 Nov 2008 12:28:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: dv1394.c missing endian swap?
References: <1226509038.5368.28.camel@brick>
In-Reply-To: <1226509038.5368.28.camel@brick>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Harvey Harrison <harvey.harrison@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <ben.collins@ubuntu.com>

Harvey Harrison wrote:
> Stefan, Ben,
> 
> I've been working through annotating the endianness problems in
> drivers/ieee1394/ and think I may have come across a missing
> swap in dv1394.c.  This would only effect big-endian boxes.
> 
> Starting at line 2113:
> 			next->u.in.il.q[0] |= 3 << 20; /* enable interrupt */
> 			next->u.in.il.q[2] = 0; /* disable branch */
> 
> 			/* link previous to next */
> 			prev_i = (next_i == 0) ? (MAX_PACKETS * video->n_frames - 1) : (next_i - 1);
> 			f = video->frames[prev_i / MAX_PACKETS];
> 			prev = &(f->descriptor_pool[prev_i % MAX_PACKETS]);
> 			if (prev_i % (MAX_PACKETS/2)) {
> 				prev->u.in.il.q[0] &= ~(3 << 20); /* no interrupt */
> 			} else {
> 				prev->u.in.il.q[0] |= 3 << 20; /* enable interrupt */
> 			}
> 
> I think all three accesses of .q[0] should be cpu_to_le32(3 << 20) or ~cpu_to_le32(3 << 20)
> as appropriate.  It's treated as a little-endian register averywhere else in code.
> 
> Am I mistaken?

Could indeed be a bug.  I don't remember somebody reporting it though.
I logged it as http://bugzilla.kernel.org/show_bug.cgi?id=12077 and
closed it as "won't fix" right away; but if you want to submit a patch
then we could as well fix it.
-- 
Stefan Richter
-=====-==--- =-== =-==-
http://arcgraph.de/sr/



