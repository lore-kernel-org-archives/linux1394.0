Subject: Re: HM-DH30000U and linux firewire
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1107917552.21171.45.camel@polly.zimage.com>
References: <1107917552.21171.45.camel@polly.zimage.com>
Message-Id: <1107958493.4114.30.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  9 06:23:01 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jeff Gustafson <ncjeffgus@zimage.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2005-02-08 at 18:52 -0800, Jeff Gustafson wrote:
> Hello all,
>       I've been playing around with the dev version of libiec61883.  It looks
> like there are tools to finally send my mpeg-ts files to the JVC HM-
> DH30000U DVHS deck.  I can't seem to get it to work though.  Here is
> what plugreport shows:
> 
> ./plugreport
> Host Adapter 0
> ==============
> 
> Node 0 GUID 0x000d6100002c344a
> ------------------------------
> libiec61883 error: error reading oMPR
> libiec61883 error: error reading iMPR
> 
> Node 1 GUID 0x00808801011002b1
> ------------------------------
> oMPR n_plugs=1, data_rate=1, bcast_channel=63
> oPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
>         channel=63, data_rate=1, overhead_id=15, payload=146
> iMPR n_plugs=2, data_rate=1
> iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
>         channel=63

hmm.. why is this plug not online? I am not sure which plug performs
what; the protocols in libiec61883 do not provide that level of
information. Nevertheless, test-mpeg2 will locate the first online plug
and use it...

> iPCR[1] online=1, bcast_connection=0, n_p2p_connections=0
>         channel=63
> 
>       For sending the file I'm using the command: 
> 
>               cat filename | ./test-mpeg2 -t 1 -p 0

Are you sure -p 0 is correct? Usually a program id (PID) is >0. Try
leaving this option out.

>       Is there anything special I need to twiddle with for the deck to start
> taking in the MPEG streams? 

Perhaps, as I recall from reading about this device; I have never used
one. However, test-mpeg2 should say something about which channel it is
using, and there might be a manual process on the deck to tell it to use
the same channel. The plug manipulation test-mpeg2 performs as part of a
connection management procedure is supposed to do that, but I do recall
some device selection capability on the deck. Also, as I recall, the
deck might be looking for plugs running on your system with which to
communicate. Try running examples/test-plugs in a separate terminal
window before test-mpeg2.

>       I'm borrowing this deck so I don't have any tapes with pre-recorded
> stuff on them to know if I can receive anything yet.

It might be more reliable at first to transmit something you captured
from the deck itself.

>       Am I jumping in too early the dev versions of this stuff or should this
> work?

Not too early. This code is based upon previously known working code,
that worked with the JVC D-VHS decks. I can only test with a 169time.com
equipped receiver that is probably more forgiving. I believe all the
pieces are there and working correctly, but there is just some process
required to make it work for your DVHS deck.

If you first run test-plugs first, then tell the deck to use device 0,
maybe plugreport will reveal input plug 0 comes online? Then, maybe it
is clear to run test-mpeg2. This is just speculation to give more ideas
of things to try.









