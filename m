Date: Thu, 24 Feb 2011 13:04:18 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH v5] ALSA: add Griffin FireWave/LaCie FireWire Speakers
	driver
Message-ID: <20110224180418.GE31519@redhat.com>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <4D6609C2.4070604@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D6609C2.4070604@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

This doesn't compile on my system (2.6.38-0.rc6.git0.1.fc16.x86_64, pathnames
trimmed for readability):
sound/firewire.v5/amdtp.c: In function 'amdtp_out_stream_set_pcm_format':
sound/firewire.v5/amdtp.c:155:23: warning: assignment from incompatible pointer type [enabled by default]
sound/firewire.v5/amdtp.c:158:23: warning: assignment from incompatible pointer type [enabled by default]
sound/firewire.v5/amdtp.c: In function 'calculate_syt':
sound/firewire.v5/amdtp.c:200:41: warning: variable 'syt_index' set but not used [-Wunused-but-set-variable]
sound/firewire.v5/amdtp.c: In function 'queue_out_packet':
sound/firewire.v5/amdtp.c:330:3: warning: passing argument 2 of 's->transfer_samples' from incompatible pointer type [enabled by default]
sound/firewire.v5/amdtp.c:330:3: note: expected '__be32 *' but argument is of type 'struct snd_pcm_substream *'
sound/firewire.v5/amdtp.c:330:3: warning: passing argument 3 of 's->transfer_samples' makes integer from pointer without a cast [enabled by default]
sound/firewire.v5/amdtp.c:330:3: note: expected 'unsigned int' but argument is of type '__be32 *'
sound/firewire.v5/amdtp.c:330:3: error: too many arguments to function 's->transfer_samples'

What do you build it against?  In the mean time, I'll see if there's a
simple fixup that I'm missing.

     -- JF



