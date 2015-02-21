Message-ID: <54E90F78.7040803@ladisch.de>
Date: Sun, 22 Feb 2015 00:06:32 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [PATCH 0/4] ALSA: fireworks/bebob/dice/oxfw: fix
	kernel oops at unplugging during streaming
References: <1424530500-9116-1-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1424530500-9116-1-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: tiwai@suse.de, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Takashi Sakamoto wrote:
> With this patchset, each driver keeps a reference to FireWire unit till
> all of ALSA applications close its character devices. This may be against
> IEEE 1394 bus driver developers' expectation to high-level drivers.

The fw_unit reference counting was designed for situations like this.


Regards,
Clemens



