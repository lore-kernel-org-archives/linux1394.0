Subject: Re: Jack Audio/MIDI/mLAN stuff - conversations here?
From: Bob Ham <rah@bash.sh>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGEEPMBIAB.mknecht@controlnet.com>
References: <NDBBLGIKBJENLAMOLFHGEEPMBIAB.mknecht@controlnet.com>
Message-Id: <1046378686.8807.87.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 12:50:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-02-27 at 19:42, Mark Knecht wrote:
> Hi,
>    I made the suggestion this morning on the Jack-developers list that the
> 1394 part of our conversations for Jack over 1394 actually take place on
> this list. I think that's appropriate, but if you all think they should
> happen somewhere else, please let me know where would be more appropriate.

Hello linux 1394 world :)

>    In that arena, I think the main issues at hand right now might be:
> 
> 1) Using the OHCI controller to generate and audio clock for Jack and Alsa
> when the machine has no sound card.

Sounds like the right way to go.

> 2) 61883 related stuff - what exists and what needs to be developed to
> generate, transmit and receive 61883 type packets? I think that Manfred's
> work does reception only. Is this correct?

Indeed.  There's the amdtpplay application which is what I assume you
mean.  This seems to be fairly specific to the task in hand; it seems to
just rip the audio data from the iso packets and shove it at the OSS
device as quick as it can.  It seems to rely on libraw1394 for most of
its work.  I don't think it'll be much use for audio-specifics
unfortunately.

Then there's the amdtp kernel module.  This is obviously a lot more
in-depth.  Unfortunately, it seems to have been designed with OSS-style
operation in mind.  It seems to stream packets to the DMA engine
(whatever that is; I assume it eventually gets the packets on the wire
in a timely fashion.)  I think we would need to periodically get asked
for a block of packets rather than appending them to a list as quickly
as possible.  I don't know if the lower layers will allow this to be
done tho.

> 3) Connection management - most all of these protocols seem to use the PCR
> concepts, which I do not understand well at all. Are the right folks, or at
> least interested folks, here? I think so, but just checking.

Over my head right now :)

Bob

-- 
Bob Ham <rah@bash.sh>




