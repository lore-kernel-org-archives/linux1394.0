From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: [Jackit-devel] alsa pcm_jack plugin
Message-ID: <NDBBLGIKBJENLAMOLFHGCECLBJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1046449681.8806.400.camel@insanity.tek.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 09:23:12 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

> 
> I'm just worried about the organisation of code.  Basically, I reckon it
> would be better to use a function
> rawiso_call_me_when_the_iso_buffers_need_filling rather than
> amdtp_call_me_when_the_audio_buffers_need_filling.  The AMDTP stuff
> would be something like amdtp_create_iso_packet (audio_data_t *data). 
> At least, that's what I'd prefer.
> 
Cool. Got it. Thanks.

Mark




