Date: Tue, 1 Mar 2011 14:22:33 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH 1/2 v7] ALSA: add LaCie FireWire Speakers/Griffin
	FireWave Surround driver
Message-ID: <20110301192233.GA2844@redhat.com>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
	<20110224180418.GE31519@redhat.com> <4D669F88.5040005@ladisch.de>
	<4D67588D.3000200@ladisch.de> <4D6CC2BE.2010506@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D6CC2BE.2010506@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Tue, Mar 01, 2011 at 10:56:14AM +0100, Clemens Ladisch wrote:
> Add a driver for two playback-only FireWire devices based on the OXFW970
> chip.
> 
> v2: better AMDTP API abstraction; fix fw_unit leak; small fixes
> v3: cache the iPCR value
> v4: FireWave constraints; fix fw_device reference counting;
>     fix PCR caching; small changes and fixes
> v5: volume/mute support; fix crashing due to pcm stop races
> v6: fix build; one-channel volume for LaCie
> v7: use signed values to make volume (range checks) work; fix function
>     block IDs for volume/mute; always use channel "0" for LaCie volume
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> Acked-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
Tested by: Jay Fenlason <fenlason@redhat.com>

This version works fine on my Griffin FireWave so far.  The mixer
works (volumes and mute).  The ALSA configuration file appears to work.

I'm getting audio glitching in some channels, but the glitching
continues when PulseAudio is sending silence to the device (and I can
see that it's getting all zeros in Nosy), so I think it may be a
hardware issue rather than the driver.  It bears further
investigation, but I don't think it's a compelling reason to delay
upstreaming the driver.  I'm not getting the glitching when using
speaker-test, only ogg123 (with and without PulseAudio).

			-- JF




