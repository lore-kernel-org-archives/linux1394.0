Subject: video1394: approach to enable video1394 capturing with only one framebuffer
MIME-Version: 1.0
From: markus.tavenrath@philips.com
Message-ID: <OF475E83CB.D4EF33A7-ONC1256FA2.004A7EF9-C1256FA2.004CFB42@philips.com>
Content-Type: multipart/alternative; boundary="=_alternative 004CFB1BC1256FA2_="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 06:02:34 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multipart message in MIME format.
--=_alternative 004CFB1BC1256FA2_=
Content-Type: text/plain; charset="US-ASCII"

Hi,

using video1394 with only one frame buffer always produces a lock when 
waiting for the second image
All anwers covering this problem states there is no chance to use only one 
buffer. Even two buffers
can produce a block (I've verified that). I have to use at least 3 buffers 
for a stable configuration.

To get rid of this limitation (and to find out where it does come from) 
I've analysed video1394.c and
probably found the reason in the video1394_ioctl function.

For the following code I assume that we have only one buffer 0. So 
d->last_buffer must be the same
as v.buffer = 0

This is an extract of video1394.c, function video1394_ioctl, case 
VIDEO1394_LISTEN_QUEUE_BUFFER:

                d->buffer_status[v.buffer]=VIDEO1394_BUFFER_QUEUED;

// here we set the branch to buffer 0 
                if (d->last_buffer>=0)
 d->ir_prg[d->last_buffer][d->nb_cmd-1].branchAddress =
 cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer], 0)
                                        & 0xfffffff0) | 0x1);

                d->last_buffer = v.buffer;
// and here we clear the branch to buffer 0
                d->ir_prg[d->last_buffer][d->nb_cmd-1].branchAddress = 0;

        }


The reason why more than one buffer have to be used it that we let the 
last buffer branch to the new listen-buffer 
and clear this branch in the next line, because the last buffer is also 
the next-buffer. I'm thinking about
implementing one of two the following solutions:

Solution1 (a really bad had):

If we have only one buffer we have to stop and restart the dma context 
each time we want to listen

Solution2 (probably a good solution):

Add a new dma prog whoose only job is to wait until a new listen request 
is done. This dma prog should
be always the last prog in the dma ctx. This should be the more generic 
and safe method.

Are there any reasons for not using solution 2? How can i submit my 
chances when they are done? Does anyone
have other solutions?


Greetings,

Markus Tavenrath
--=_alternative 004CFB1BC1256FA2_=
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"


<br><font size=2 face="Courier New">Hi,</font>
<br>
<br><font size=2 face="Courier New">using video1394 with only one frame
buffer always produces a lock when waiting for the second image</font>
<br><font size=2 face="Courier New">All anwers covering this problem states
there is no chance to use only one buffer. Even two buffers</font>
<br><font size=2 face="Courier New">can produce a block (I've verified
that). I have to use at least 3 buffers for a stable configuration.</font>
<br>
<br><font size=2 face="Courier New">To get rid of this limitation (and
to find out where it does come from) I've analysed video1394.c and</font>
<br><font size=2 face="Courier New">probably found the reason in the video1394_ioctl
function.</font>
<br>
<br><font size=2 face="Courier New">For the following code I assume that
we have only one buffer 0. So d-&gt;last_buffer must be the same</font>
<br><font size=2 face="Courier New">as v.buffer = 0</font>
<br>
<br><font size=2 face="Courier New">This is an extract of video1394.c,
function video1394_ioctl, case VIDEO1394_LISTEN_QUEUE_BUFFER:</font>
<br>
<br><font size=2 face="Courier New">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; d-&gt;buffer_status[v.buffer]=VIDEO1394_BUFFER_QUEUED;</font>
<br>
<br><font size=2 face="Courier New">// here we set the branch to buffer
0 </font>
<br><font size=2 face="Courier New">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; if (d-&gt;last_buffer&gt;=0)</font>
<br><font size=2 face="Courier New">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; d-&gt;ir_prg[d-&gt;last_buffer][d-&gt;nb_cmd-1].branchAddress
=</font>
<br><font size=2 face="Courier New">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; cpu_to_le32((dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[v.buffer],
0)</font>
<br><font size=2 face="Courier New">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &amp;
0xfffffff0) | 0x1);</font>
<br>
<br><font size=2 face="Courier New">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; d-&gt;last_buffer = v.buffer;</font>
<br><font size=2 face="Courier New">// and here we clear the branch to
buffer 0</font>
<br><font size=2 face="Courier New">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; d-&gt;ir_prg[d-&gt;last_buffer][d-&gt;nb_cmd-1].branchAddress
= 0;</font>
<br>
<br><font size=2 face="Courier New">&nbsp; &nbsp; &nbsp; &nbsp; }</font>
<br>
<br>
<br><font size=2 face="Courier New">The reason why more than one buffer
have to be used it that we let the last buffer branch to the new listen-buffer
</font>
<br><font size=2 face="Courier New">and clear this branch in the next line,
because the last buffer is also the next-buffer. I'm thinking about</font>
<br><font size=2 face="Courier New">implementing one of two the following
solutions:</font>
<br>
<br><font size=2 face="Courier New">Solution1 (a really bad had):</font>
<br>
<br><font size=2 face="Courier New">If we have only one buffer we have
to stop and restart the dma context each time we want to listen</font>
<br>
<br><font size=2 face="Courier New">Solution2 (probably a good solution):</font>
<br>
<br><font size=2 face="Courier New">Add a new dma prog whoose only job
is to wait until a new listen request is done. This dma prog should</font>
<br><font size=2 face="Courier New">be always the last prog in the dma
ctx. This should be the more generic and safe method.</font>
<br>
<br><font size=2 face="Courier New">Are there any reasons for not using
solution 2? How can i submit my chances when they are done? Does anyone</font>
<br><font size=2 face="Courier New">have other solutions?</font>
<br>
<br>
<br><font size=2 face="Courier New">Greetings,</font>
<br>
<br><font size=2 face="Courier New">Markus Tavenrath</font>
--=_alternative 004CFB1BC1256FA2_=--



