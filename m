Date: Tue, 15 Feb 2011 10:14:40 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH v4] ALSA: add Griffin FireWave/LaCie FireWire Speakers
	driver
Message-ID: <20110215151439.GS17349@redhat.com>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <20110214224106.GQ17349@redhat.com>
	<4D5A3819.2030105@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D5A3819.2030105@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Tue, Feb 15, 2011 at 09:23:53AM +0100, Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > I had nosy running at the time, but unfortunately, I wasn't capturing
> > ISO packets, only async.  The async traffic looked fine:
> > 
> > 417871 offs=0xfffff0000b00, data=[00ff1900 9001ffff]
> > 418721 offs=0xfffff0000984, data=[80000000 81000000]
> 
> This sets the sample rate to 44.1 kHz, and starts the stream.
> 
> > 266522 offs=0xfffff0000984, data=[81000000 80000000]
> 
> This stops the stream again.  I'd guess this is immediately before the
> crash.
> 
> > BUG: unable to handle kernel NULL pointer dereference at 00000c0
> > IP: out_packet_callback+0x268/2d7 [snd_firewire_lib]
> > 
> > I had just played a song with ogg123, and I think PulseAudio was
> > suspending the device.
> 
> > My guess is a race in the shutdown code...
> 
> The driver assumes that the last callback invocation will happen before
> fw_iso_context_stop() has returned.  With tasklets, this is not actually
> true.  (The firedtv driver should have the same problem.)
> 
> I'll look into fixing the OHCI driver.

I ran
  for X in `cat /tmp/a`; do echo $X ; ogg123 -q -K 5 $X ; sleep 10; done
on my machine right before I went home last night.  It got through
about a hundred songs before killing the machine, so it's not a
particularly common race, but I'm now confident I can reproduce it
(slowly) as needed.

		-- JF



