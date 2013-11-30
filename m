Message-ID: <529A2691.4000401@monom.org>
Date: Sat, 30 Nov 2013 18:55:29 +0100
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] [RFC][PATCH 00/13] bebob: a new driver for BridgeCo
	BeBoB based device
References: <1385186965-8303-1-git-send-email-o-takashi@sakamocchi.jp>
In-Reply-To: <1385186965-8303-1-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, clemens@ladisch.de, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Hi Takashi,

On 11/23/2013 07:09 AM, Takashi Sakamoto wrote:
> In previous series of patch, I showed enhancement of current firewire-lib. So
> I should show the way to use new functions in each driver side. This driver is
> under development but functionalities for streaming seems to be fixed.  I'm
> happy to receive your comments.

I have tried this series (incl. the bug fix you recommend) on a FA-66. 
While I see some output in alsa-info, pulseaudio didn't pick it up. I
also noted that some logs in the dmesg. I am not sure what is supposed
to work already or not.

Here are my logs

http://www.monom.org/misc/alsa-firewire/2013-11-30

cheers,
daniel



