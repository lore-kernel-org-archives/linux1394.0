Subject: Re: [Jackit-devel] alsa pcm_jack plugin
From: Bob Ham <rah@bash.sh>
In-Reply-To: <1046437548.1264.11.camel@Godzilla>
References: <NDBBLGIKBJENLAMOLFHGCEPFBIAB.mknecht@controlnet.com>
	 <1046379477.8739.99.camel@insanity.tek.net>
	 <20030227183332.A25698@morpheus>
	 <1046434530.8806.149.camel@insanity.tek.net>
	 <1046437548.1264.11.camel@Godzilla>
Message-Id: <1046449681.8806.400.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 08:29:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-28 at 13:05, Mark Knecht wrote:

> > I would much rather have the AMDTP just do the appropriate things with
> > individual packets rather than putting them on the wire itself.  Ie, in
> > the protocol stack, have the AMDTP stuff sit *next* to your audio-1394
> > program rather than between it and the rawiso driver.  I don't know
> > about the standard at all, so I don't know if it's necessary to do
> > AMDTP-specific stuff (apart from with the packet format) when getting
> > data on the wire.
> > 
> Not totally sure I'm following. To some extent I think it does, along
> with all the other protocol driverss, as you can transfer AMDTP, raw
> isochronous, asynchronous, mLAN and other protocols on the 1394 bus at
> the same time.

I'm just worried about the organisation of code.  Basically, I reckon it
would be better to use a function
rawiso_call_me_when_the_iso_buffers_need_filling rather than
amdtp_call_me_when_the_audio_buffers_need_filling.  The AMDTP stuff
would be something like amdtp_create_iso_packet (audio_data_t *data). 
At least, that's what I'd prefer.

Bob

-- 
Bob Ham <rah@bash.sh>




