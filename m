Message-ID: <52B18D9D.5020905@sakamocchi.jp>
Date: Wed, 18 Dec 2013 20:57:17 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: firewire-lib: Add support for AMDTP transmit stream and PCM
	capture
References: <1385186884-8259-1-git-send-email-o-takashi@sakamocchi.jp>
	<1385186884-8259-6-git-send-email-o-takashi@sakamocchi.jp>
	<52936C65.9020602@ladisch.de>
In-Reply-To: <52936C65.9020602@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Hi Clemens,

(Nov 26 2013 00:27), Clemens Ladisch wrote:
> It might be a good idea to completely drop S16 support.

As long as I investigated some resources given by Echo Audio, there are 
no way to change PCM format in transmitted packet. This is the same for 
some documents related to BeBoB.

So I agree with this idea for Fireworks/BeBoB. But I don't know about 
the other devices.


Regards

Takashi Sakamoto




