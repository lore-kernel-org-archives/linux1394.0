Subject: Re: HM-DH30000U and linux firewire
From: Jeff Gustafson <ncjeffgus@zimage.com>
In-Reply-To: <1108004152.30336.28.camel@kino.dennedy.org>
References: <1107917552.21171.45.camel@polly.zimage.com>
	 <1107958493.4114.30.camel@kino.dennedy.org>
	 <1107990130.12800.8.camel@polly.zimage.com>
	 <1108004152.30336.28.camel@kino.dennedy.org>
Message-Id: <1108005838.12800.14.camel@polly.zimage.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  9 19:24:27 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-02-09 at 21:55 -0500, Dan Dennedy wrote:
> On Wed, 2005-02-09 at 15:02 -0800, Jeff Gustafson wrote:

> > 
> > 	I removed that option now.  Didn't seem to change anything.
> 
> OK, please leave -p out from now on until you learn how to determine
> what PIDs are in your files.

	Actually, I think the program ID was 1, but I has 0 by mistake.
mplayer reports that the program ID is 1.

> > 	I might try taking some standard def stuff and recording it to mpeg2
> > and see what happens.  My understanding is that the deck will do this
> > since it has a mpeg encoder chip in it.
> 
> Please do.

	No prob.

> > libiec61883 warning: Overlayed connection on channel 63.
> > You may need to manually set the channel on the transmitting node.
> > couldn't find a PCR within 20000 packets; giving up
> > (try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD
> > couldn't find a PCR within 20000 packets; giving up
> > (try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD
> > Starting to transmit
> 
> These messages worry me. Where did you get the stream your are trying to
> transmit?

	Off of my pcHDTV HD-2000 digital TV card via mythtv.  This was a while
ago.  It's from the Olympics.

> > 	I ran plugreport during the recording.  Here's the output:
> > 
> > Host Adapter 0
> > ==============
> > 
> > Node 0 GUID 0x000d6100002c344a
> > ------------------------------
> > libiec61883 error: error reading oMPR
> > libiec61883 error: error reading iMPR
> > 
> > Node 1 GUID 0x00808801011002b1
> > ------------------------------
> > oMPR n_plugs=1, data_rate=1, bcast_channel=63
> > oPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
> >         channel=63, data_rate=1, overhead_id=0, payload=146
> > iMPR n_plugs=2, data_rate=1
> > iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
> >         channel=63
> > iPCR[1] online=1, bcast_connection=0, n_p2p_connections=3
> >         channel=63
> 
> Hmm. how did this connection count get from 1 to 3? It is easy for these
> registers to get fouled up. You can use 'plugctl -n 1
> iPCR[1].n_p2p_connections=0' to try to reset it to zero. You could also
> do 'plugctl -n 1 iPCR[0].online=1' to try to force the first plug online
> to see if that helps any. 

	It might be because I kept running plugtest at the same time as mpeg-
test.

> > 	And then for playback:
> > 
> > # dvcont play;sleep 1;./test-mpeg2 -r 1
> > libiec61883 warning: Transmission node has no plugs online!
> > libiec61883 error: Channel 63 not available.
> > Connect failed, reverting to broadcast channel 63.
> > Starting to receive
> 
> and does it capture anything when you have something to play?

	I should know this evening. 

> > 	Any ideas?
> 
> There are so many things to try.

	:) okay... will keep plodding along.

				...Jeff




