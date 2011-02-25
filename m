Date: Fri, 25 Feb 2011 14:06:32 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH v6] ALSA: add LaCie FireWire Speakers/Griffin FireWave
	Surround driver
Message-ID: <20110225190632.GI31519@redhat.com>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
	<20110224180418.GE31519@redhat.com> <4D669F88.5040005@ladisch.de>
	<4D67588D.3000200@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D67588D.3000200@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

The mixer controls don't work at all on the FireWave.

The volume controls don't work because the device uses a signed 16-bit
value for level (min -32768, max 0), and the code expects an unsigned
value.  The code doesn't know how to handle min > max (in u16 math)
and chokes.  Once I modified fwspk_volume_command() to offset the
register values by 0x8000 it works.

Also, the mute command attempts to use function block 2, which has no
visible effect, rather than function block 1, which mutes the device.
Once I modified fwspk_mute_command() to use the correct function
block, it works.

			-- JF



