Message-ID: <4D779567.6090608@ladisch.de>
Date: Wed, 09 Mar 2011 15:57:43 +0100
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

So in theory, you could just avoid using the top volume levels?
(Or better let the driver clip them off?)

> I still need to investigate what the Griffin driver on the Mac does
> wrt switching in and out of Dolby mode.  It would be good if
> snd-firewire-speakers could at least take it out of Dolby mode in case
> a Mac left it in that state.

>>>From what I know about the protocol, the "Dolby" label is contained in
the meta data that this driver already sends, i.e., the data should
already be properly markes as non-Dolby.

Is this a problem that actually happens?

> Oh, and snd-firewire-speakers does not coexist well with with a Mac on
> the same bus.  It appears to loop forever logging errors that the plug
> register is in use, instead of returning EBUSY to userspace and giving
> up.

When the driver outputs the "plug is already in use" message, it _does_
return EBUSY to userspace and gives up.  However, it cannot prevent
userspace from trying to start the stream right again.  Which software
is this?

> The Mac is apparently not smart enough to only stream to the
> device when it has something to play, which does terrible things for
> power consumption.

There are many complaints about this, especially for laptops where the
CPU fan is noticeable.


Regards,
Clemens



