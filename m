Subject: Re: [libiec61883] amdtp receive using the rawiso API
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20041208012736.02bfd1bc.hugo@hugovil.com>
References: <20041205232033.748587fa.hugo@hugovil.com>
	 <22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
	 <20041206230837.60b638fd.hugo@hugovil.com>
	 <1102394426.6743.40.camel@kino.dennedy.org>
	 <20041207113832.6e4ec197.hvilleneuve@cvds.com>
	 <20041207142908.10070e60.hvilleneuve@cvds.com>
	 <1102476725.19877.23.camel@kino.dennedy.org>
	 <20041208012736.02bfd1bc.hugo@hugovil.com>
Message-Id: <1102652520.31207.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  9 20:29:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-12-08 at 01:27 -0500, Hugo Villeneuve wrote:
> Before your mods, I wrote the rx handler so that it would only strip
> the AM824 label from the 32-bits MBLA value, giving a 24-bits sample,
> but still transmitting that stripped 32-bits value to the user
> handler. I did that because I needed to record 24-bits samples, not
> 16-bits.
> 
> There should be a size (16, 20 or 24-bits) argument specified in the
> amdtp_recv_init() function. After that, we must decide on how we pass
> samples back to user handler: do we always use 32-bits, and only clear
> unused bits, or maybe we use two different user handlers callbacks
> functions types, one receiving a int16_t (for 16-bits PCM) buffer, and
> the other a int32_t buffer (for 20 and 24-bits PCM). Or maybe another
> method?

OK, I modified the receive handler to reformat the data _only_ when it
is 16bits pcm.

Now, I see some fundamental flaws in the amdtp receive API. There is no
way for the user to know the format, sample_format, frequency, and
channels! The amdtp struct used to be public, but even that was only
partly helpful. Having to make the amdtp struct global or referenced
from one's own struct passed via the opaque pointer in the callback is
inconvenient. Rather, we should follow the model of rawiso and other
parts of libiec61883. I modified the callback prototype to include these
4 additional metadata parameters to the user.

One question: is it correct the clear the label area of the sample
quadlet for IEC958 audio data? After looking at the amdtp kernel module
I decided not to clear it because the application might find useful
stuff in there.

This is all checked in.





