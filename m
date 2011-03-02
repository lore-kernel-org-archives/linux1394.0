Date: Wed, 2 Mar 2011 16:26:14 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH 1/2 v7] ALSA: add LaCie FireWire Speakers/Griffin
	FireWave Surround driver
Message-ID: <20110302212613.GB2844@redhat.com>
References: <4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
	<20110224180418.GE31519@redhat.com> <4D669F88.5040005@ladisch.de>
	<4D67588D.3000200@ladisch.de> <4D6CC2BE.2010506@ladisch.de>
	<20110301192233.GA2844@redhat.com> <4D6DF312.6000107@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D6DF312.6000107@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Wed, Mar 02, 2011 at 08:34:42AM +0100, Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > I'm getting audio glitching in some channels, but the glitching
> > continues when PulseAudio is sending silence to the device (and I can
> > see that it's getting all zeros in Nosy), so I think it may be a
> > hardware issue rather than the driver.  It bears further
> > investigation, but I don't think it's a compelling reason to delay
> > upstreaming the driver.
> 
> Well, how bad is the glitching?

Unpleasant enough to make the affected channel(s) unlistenable.

> > I'm not getting the glitching when using speaker-test, only ogg123
> > (with and without PulseAudio).
> 
> It might be possible that sending only two channels does not actually
> work.

PulseAudio opens the device in six-channel mode and upmixes the audio
internally (apparently with bugs, but that's PulseAudio's problem,
not yours).  I was hearing the glitching on the LFE channel with
PulseAudio, and on the left channel (in two channel mode) without it.
I thought it was possibly another PulseAudio problem until it
continued after the music ended.

I'm wondering if it's an artifact of ogg123 streaming at 44.1k and
speaker-test streaming at 48k.  More experimentation is needed.

I don't know if the FireWave pays any attention to the timestamps in
the packet headers, but that's the only thing I can think of that
might be able to cause noise on the output side when the audio data is
all zeros.

> Please try the following commands to compare stereo and surround
> silence:
>   aplay -D hw:FireWave -t raw -f dat -c 2 /dev/zero
>   aplay -D hw:FireWave -t raw -f dat -c 6 /dev/zero

First I'll need a chance to reboot the box back into Rawhide.  I see
several possible ways of attacking this.  One way is to force
PulseAudio to vary its datarate, and see if that has any effect on the
audio.  Another would be to compare the timestamps
snd-firewire-speakers generates with the ones from my gstreamer
plugin (since I haven't heard the gstreamer plugin glitch).

I wonder if I can run the output from the FireWave into the line in on
a different sound device in order to capture what the glitching sounds
like.  If I can do that, I'll send you a .wav file. :-)

			-- JF



