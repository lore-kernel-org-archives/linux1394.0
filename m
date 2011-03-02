Message-ID: <4D6DF312.6000107@ladisch.de>
Date: Wed, 02 Mar 2011 08:34:42 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/2 v7] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
	<20110224180418.GE31519@redhat.com>
	<4D669F88.5040005@ladisch.de> <4D67588D.3000200@ladisch.de>
	<4D6CC2BE.2010506@ladisch.de> <20110301192233.GA2844@redhat.com>
In-Reply-To: <20110301192233.GA2844@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> I'm getting audio glitching in some channels, but the glitching
> continues when PulseAudio is sending silence to the device (and I can
> see that it's getting all zeros in Nosy), so I think it may be a
> hardware issue rather than the driver.  It bears further
> investigation, but I don't think it's a compelling reason to delay
> upstreaming the driver.

Well, how bad is the glitching?

> I'm not getting the glitching when using speaker-test, only ogg123
> (with and without PulseAudio).

It might be possible that sending only two channels does not actually
work.

Please try the following commands to compare stereo and surround
silence:
  aplay -D hw:FireWave -t raw -f dat -c 2 /dev/zero
  aplay -D hw:FireWave -t raw -f dat -c 6 /dev/zero


Regards,
Clemens



