Message-ID: <4D5A3819.2030105@ladisch.de>
Date: Tue, 15 Feb 2011 09:23:53 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH v4] ALSA: add Griffin FireWave/LaCie FireWire Speakers
	driver
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <20110214224106.GQ17349@redhat.com>
In-Reply-To: <20110214224106.GQ17349@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> I had nosy running at the time, but unfortunately, I wasn't capturing
> ISO packets, only async.  The async traffic looked fine:
> 
> 417871 offs=0xfffff0000b00, data=[00ff1900 9001ffff]
> 418721 offs=0xfffff0000984, data=[80000000 81000000]

This sets the sample rate to 44.1 kHz, and starts the stream.

> 266522 offs=0xfffff0000984, data=[81000000 80000000]

This stops the stream again.  I'd guess this is immediately before the
crash.

> BUG: unable to handle kernel NULL pointer dereference at 00000c0
> IP: out_packet_callback+0x268/2d7 [snd_firewire_lib]
> 
> I had just played a song with ogg123, and I think PulseAudio was
> suspending the device.

> My guess is a race in the shutdown code...

The driver assumes that the last callback invocation will happen before
fw_iso_context_stop() has returned.  With tasklets, this is not actually
true.  (The firedtv driver should have the same problem.)

I'll look into fixing the OHCI driver.


Regards,
Clemens



