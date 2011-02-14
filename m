Date: Mon, 14 Feb 2011 17:41:07 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH v4] ALSA: add Griffin FireWave/LaCie FireWire Speakers
	driver
Message-ID: <20110214224106.GQ17349@redhat.com>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D5928AA.4060609@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

BUG: unable to handle kernel NULL pointer dereference at 00000c0
IP: out_packet_callback+0x268/2d7 [snd_firewire_lib]

...

Call trace
? __tasklet_schedule+0x4b/0x50
handle_it_packet+0x7e/0x91 [firewire_ohci]
context_tasklet+0x74/0xed [firewire_ohci]
tasklet_action+90x7f/0xd2
__do_softirq+0xd2/0x19d
...

I had just played a song with ogg123, and I think PulseAudio was
suspending the device.  I have a cameraphone picture of the oops, if
you want details that I didn't capture here.

I had played several previous songs without trouble before things went
south.

			-- JF



