Subject: Re: HM-DH30000U and linux firewire
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1107990130.12800.8.camel@polly.zimage.com>
References: <1107917552.21171.45.camel@polly.zimage.com>
	 <1107958493.4114.30.camel@kino.dennedy.org>
	 <1107990130.12800.8.camel@polly.zimage.com>
Message-Id: <1108004152.30336.28.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  9 19:03:49 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jeff Gustafson <ncjeffgus@zimage.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-02-09 at 15:02 -0800, Jeff Gustafson wrote:
> On Wed, 2005-02-09 at 09:14 -0500, Dan Dennedy wrote:
> > On Tue, 2005-02-08 at 18:52 -0800, Jeff Gustafson wrote:
> > > Hello all,
> > >       I've been playing around with the dev version of libiec61883.  It looks
> > > like there are tools to finally send my mpeg-ts files to the JVC HM-
> > > DH30000U DVHS deck.  I can't seem to get it to work though.  Here is
> > > what plugreport shows:
> > > 
> > > ./plugreport
> > > Host Adapter 0
> > > ==============
> > > 
> > > Node 0 GUID 0x000d6100002c344a
> > > ------------------------------
> > > libiec61883 error: error reading oMPR
> > > libiec61883 error: error reading iMPR
> > > 
> > > Node 1 GUID 0x00808801011002b1
> > > ------------------------------
> > > oMPR n_plugs=1, data_rate=1, bcast_channel=63
> > > oPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
> > >         channel=63, data_rate=1, overhead_id=15, payload=146
> > > iMPR n_plugs=2, data_rate=1
> > > iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
> > >         channel=63
> > 
> > hmm.. why is this plug not online? I am not sure which plug performs
> > what; the protocols in libiec61883 do not provide that level of
> > information. Nevertheless, test-mpeg2 will locate the first online plug
> > and use it...
> 
> 	I ran test-plugs and reset the VCR and switched it to the I-3 channel
> which should tell it to send/listen on the "iLink" port (firewire).
> Here's what I get now:
> 
> Host Adapter 0
> ==============
> 
> Node 0 GUID 0x000d6100002c344a
> ------------------------------
> oMPR n_plugs=1, data_rate=2, bcast_channel=63
> oPCR[0] online=1, bcast_connection=0, n_p2p_connections=0
>         channel=0, data_rate=0, overhead_id=0, payload=242
> iMPR n_plugs=1, data_rate=2
> iPCR[0] online=1, bcast_connection=0, n_p2p_connections=0
>         channel=0
> 
> Node 1 GUID 0x00808801011002b1
> ------------------------------
> oMPR n_plugs=1, data_rate=1, bcast_channel=63
> oPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
>         channel=63, data_rate=1, overhead_id=0, payload=146
> iMPR n_plugs=2, data_rate=1
> iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
>         channel=63
> iPCR[1] online=1, bcast_connection=0, n_p2p_connections=1
>         channel=63
> 
> 
> > Are you sure -p 0 is correct? Usually a program id (PID) is >0. Try
> > leaving this option out.
> 
> 	I removed that option now.  Didn't seem to change anything.

OK, please leave -p out from now on until you learn how to determine
what PIDs are in your files.

> 
> > >       I'm borrowing this deck so I don't have any tapes with pre-recorded
> > > stuff on them to know if I can receive anything yet.
> > 
> > It might be more reliable at first to transmit something you captured
> > from the deck itself.
> 
> 	I might try taking some standard def stuff and recording it to mpeg2
> and see what happens.  My understanding is that the deck will do this
> since it has a mpeg encoder chip in it.

Please do.

> > 
> > >       Am I jumping in too early the dev versions of this stuff or should this
> > > work?
> > 
> > Not too early. This code is based upon previously known working code,
> > that worked with the JVC D-VHS decks. I can only test with a 169time.com
> > equipped receiver that is probably more forgiving. I believe all the
> > pieces are there and working correctly, but there is just some process
> > required to make it work for your DVHS deck.
> > 
> > If you first run test-plugs first, then tell the deck to use device 0,
> > maybe plugreport will reveal input plug 0 comes online? Then, maybe it
> > is clear to run test-mpeg2. This is just speculation to give more ideas
> > of things to try.
> 
> 	Here's what I get now:
> 
> # dvcont record ;sleep
> 5;cat /dtv/store/1004_20040813200000_20040814000000.nuv |./test-mpeg2 -t
> 1
> 
> libiec61883 warning: Overlayed connection on channel 63.
> You may need to manually set the channel on the transmitting node.
> couldn't find a PCR within 20000 packets; giving up
> (try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD
> couldn't find a PCR within 20000 packets; giving up
> (try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD
> Starting to transmit

These messages worry me. Where did you get the stream your are trying to
transmit?

> 	I ran plugreport during the recording.  Here's the output:
> 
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
>         channel=63, data_rate=1, overhead_id=0, payload=146
> iMPR n_plugs=2, data_rate=1
> iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
>         channel=63
> iPCR[1] online=1, bcast_connection=0, n_p2p_connections=3
>         channel=63

Hmm. how did this connection count get from 1 to 3? It is easy for these
registers to get fouled up. You can use 'plugctl -n 1
iPCR[1].n_p2p_connections=0' to try to reset it to zero. You could also
do 'plugctl -n 1 iPCR[0].online=1' to try to force the first plug online
to see if that helps any. 

> 
> 	And then for playback:
> 
> # dvcont play;sleep 1;./test-mpeg2 -r 1
> libiec61883 warning: Transmission node has no plugs online!
> libiec61883 error: Channel 63 not available.
> Connect failed, reverting to broadcast channel 63.
> Starting to receive

and does it capture anything when you have something to play?

> 	And plugreport during playback:
> 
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
> oPCR[0] online=1, bcast_connection=0, n_p2p_connections=0
>         channel=63, data_rate=1, overhead_id=0, payload=146
> iMPR n_plugs=2, data_rate=1
> iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
>         channel=63
> iPCR[1] online=0, bcast_connection=0, n_p2p_connections=1
>         channel=63
> 
> 
> 	Any ideas?

There are so many things to try.





