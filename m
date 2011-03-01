Message-ID: <4D6CC2CC.9010604@ladisch.de>
Date: Tue, 01 Mar 2011 10:56:28 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH v6] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
	<20110224180418.GE31519@redhat.com>
	<4D669F88.5040005@ladisch.de> <4D67588D.3000200@ladisch.de>
	<20110225190632.GI31519@redhat.com>
In-Reply-To: <20110225190632.GI31519@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> The volume controls don't work because the device uses a signed 16-bit
> value for level (min -32768, max 0), and the code expects an unsigned
> value.  The code doesn't know how to handle min > max (in u16 math)
> and chokes.  Once I modified fwspk_volume_command() to offset the
> register values by 0x8000 it works.

Well, I just replaced u16 with s16 ...

> Oh, and nosy shows it re-setting the mute register to its current
> value after every volume change, a needless waste of bus bandwidth.

This is the fault of the mixer application; it shouldn't write controls
that haven't changed.  However, the volume_put already optimizes away
unneeded writes, so I did the same for mute_put.


Regards,
Clemens



