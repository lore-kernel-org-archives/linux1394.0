Date: Fri, 25 Feb 2011 21:26:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v6] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
Message-ID: <20110225212623.681ceb40@stein>
In-Reply-To: <4D67588D.3000200@ladisch.de>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
	<20110224180418.GE31519@redhat.com> <4D669F88.5040005@ladisch.de>
	<4D67588D.3000200@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 25 Clemens Ladisch wrote:
> +static int fwspk_mute_command(struct fwspk *fwspk, bool *value,
> +			      enum control_action action)
> +{
> +	u8 *buf;
> +	int err;
> +
> +	buf = kmalloc(11, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	if (action == CTL_READ)
> +		buf[0] = 0x01;	/* AV/C, STATUS */
> +	else
> +		buf[0] = 0x00;	/* AV/C, CONTROL */
> +	buf[1] = 0x08;		/* audio unit 0 */
> +	buf[2] = 0xb8;		/* FUNCTION BLOCK */
> +	buf[3] = 0x81;		/* function block type: feature */
> +	buf[4] = 0x02;		/* function block ID */
> +	buf[5] = 0x10;		/* control attribute: current */
> +	buf[6] = 0x02;		/* selector length */
> +	buf[7] = 0x00;		/* audio channel number */
> +	buf[8] = 0x01;		/* control selector: mute */
> +	buf[9] = 0x01;		/* control data length */
> +	if (action == CTL_READ)
> +		buf[10] = 0xff;
> +	else
> +		buf[10] = *value ? 0x70 : 0x60;
> +
> +	err = fcp_avc_transaction(fwspk->unit, buf, 11, buf, 11, 0x3fe);
> +	if (err < 0)
> +		goto error;
> +	if (err < 11) {
> +		dev_err(&fwspk->unit->device, "short FCP response\n");
> +		err = -EIO;
> +		goto error;
> +	}
> +	if (buf[0] !=
> +	    (action == CTL_READ ? 0x0c /* STABLE */ : 0x09 /* ACCEPTED */)) {
> +		dev_err(&fwspk->unit->device, "mute command failed\n");
> +		err = -EIO;
> +		goto error;
> +	}

For the LaCie Speakers, I had to change function block ID to 1.  Otherwise
the probe fails due to FCP response with response code 8 = not implemented.

With function block 1 and two printks around the fcp_avc_transaction call,
the driver probe looks thusly:
snd_firewire_speakers fw1.0: -> 01 08 b8 81 01 02 02 00 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 01 02 02 00 02 02 d2 ee
snd_firewire_speakers fw1.0: -> 01 08 b8 81 01 03 02 00 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 01 03 02 00 02 02 00 00
snd_firewire_speakers fw1.0: -> 01 08 b8 81 01 10 02 01 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 01 10 02 01 02 02 f3 bf
firewire_core: created device fw1: GUID 00d04b21010212c8, S400

Then, both alsamixer and audacious are aware of a mixer element of this
sound card.  But alsamixer only shows the bar at full volume and does
neither allow to lower nor to mute it.  Audacious2 shows the volume button
crossed out, i.e. does not let control it either.

Which of the /usr/share/alsa/cards/FWSpeakers.conf variant shall be used?
The one which you posted first, or the one with teh additional softvol
sections, or none?

With function block changed back to 2, this is how the FireWire is probed:
firewire_core: created device fw1: GUID 0012920600520991, S400
snd_firewire_speakers fw1.0: -> 01 08 b8 81 02 02 02 00 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 02 02 02 00 02 02 80 00
snd_firewire_speakers fw1.0: -> 01 08 b8 81 02 03 02 00 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 02 03 02 00 02 02 00 00
snd_firewire_speakers fw1.0: -> 01 08 b8 81 02 10 02 01 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 02 10 02 01 02 02 00 00
snd_firewire_speakers fw1.0: -> 01 08 b8 81 02 10 02 02 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 02 10 02 02 02 02 00 00
snd_firewire_speakers fw1.0: -> 01 08 b8 81 02 10 02 03 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 02 10 02 03 02 02 00 00
snd_firewire_speakers fw1.0: -> 01 08 b8 81 02 10 02 04 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 02 10 02 04 02 02 00 00
snd_firewire_speakers fw1.0: -> 01 08 b8 81 02 10 02 05 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 02 10 02 05 02 02 00 00
snd_firewire_speakers fw1.0: -> 01 08 b8 81 02 10 02 06 02 02 ff ff
snd_firewire_speakers fw1.0: <- 0c 08 b8 81 02 10 02 06 02 02 00 00

Alsamixer shows four sliders:  PCM Front, PCM Rear, PCM Center, PCM
Woofer.  All sliders are down to silent but unmuted.  I cannot change them
nor mute them either.

Audacious2 throws "ALSA error" windows without text in them and needs to be
killed.  When run in the command line, there is no useful error message
either.

SMplayer's volume slider can be moved but has no effect.  I.e. playback is
always at its loudest and features the old clipping/clicking/popping
problem that earlier iterations of the driver already exhibited.

With Speakers and FireWave, my added printks are never triggered after
device probe.  I.e. the driver's _put control ops are never entered.
-- 
Stefan Richter
-=====-==-== --=- ==--=
http://arcgraph.de/sr/



