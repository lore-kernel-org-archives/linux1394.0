Message-ID: <53080CB3.9000504@sakamocchi.jp>
Date: Sat, 22 Feb 2014 11:34:27 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: [RFC v3] [PATCH 00/52] Enhancement for support of firewire devices
References: <1391003099-7109-1-git-send-email-o-takashi@sakamocchi.jp>
	<20140221165444.GA25817@redhat.com>
In-Reply-To: <20140221165444.GA25817@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: alsa-devel@alsa-project.org, tiwai@suse.de, perex@perex.cz, ffado-devel@lists.sf.net, linux1394-devel@lists.sourceforge.net

Hi Jay,

Thanks for your testing.

But I  cannot respond to your bugs without enough information.

Please inform me what you tested. My RFC v3 patches or my repository in 
github? If my repository in github, please show me HEAD in your local 
repository.

Additionally, please send me:

1. PreSonus Inspire1394
  $ cat /proc/asound/cardX/#formation
  $ cat /proc/asound/cardX/#clock
  $ cat /proc/asound/cardX/#firmware
  $ aplay --verbose -D plughw:X /usr/share/sounds/alsa/Noise.wav
  $ arecord --verbose -D plughw:X /tmp/test.wav
  ('X' should be for inspire1394.)

2. FireWave
  $ cat /proc/asound/cards
  $ cat /proc/asound/cardY/#formation
  $ cat /proc/asound/cardY/#clock
  $ aplay --verbose -D plughw:Y /usr/share/sounds/alsa/Noise.wav
('Y' should be for FireWave.)

And I need dump of config_rom for FireWave.
  $ hexdump -C /sys/bus/firewire/devices/fwZ/config_rom
('Z' should be 1 or 2 for FireWave.)


Regards

Takashi Sakamoto
o-takashi@sakamocchi.jp




