Message-ID: <4D874C73.10103@ladisch.de>
Date: Mon, 21 Mar 2011 14:02:43 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/2 v7] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
References: <4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
	<20110224180418.GE31519@redhat.com>
	<4D669F88.5040005@ladisch.de> <4D67588D.3000200@ladisch.de>
	<4D6CC2BE.2010506@ladisch.de> <20110301192233.GA2844@redhat.com>
	<4D6DF312.6000107@ladisch.de> <20110303224612.GA21068@redhat.com>
	<4D709848.4080101@ladisch.de> <20110308182324.GA26141@redhat.com>
In-Reply-To: <20110308182324.GA26141@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> With the following patch I no longer get glitching on the LFE
> channel.  Apparently the device was clipping internally when the
> sixteen bit output from ogg123/PulseAudio was shifted into the
> high-order bits of the 24-bit space.  Putting it in the middle of the
> space prevents glitching while providing reasonably loud output.

This patch reduces the precision by four bits (but only with 16-bit
samples); this is the equivalent of changing the volume by a factor
of 1/16 = 0.0625.

Could you please check with a test file generated with
"sox test.wav -v 0.125 test2.wav" if shifting by less than four
bits would be sufficient?


Regards,
Clemens



