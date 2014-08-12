Message-ID: <53E9BDC2.3000801@ladisch.de>
Date: Tue, 12 Aug 2014 09:09:54 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [RFC][PATCH 00/15 v4] OXFW driver, a succesor to
	firewire-speakers
References: <1399991272-5807-1-git-send-email-o-takashi@sakamocchi.jp>
	<53E795BD.1070100@ladisch.de> <53E957EA.3030601@sakamocchi.jp>
In-Reply-To: <53E957EA.3030601@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: alsa-devel@alsa-project.org, fenlason@redhat.com, ffado-devel@lists.sf.net, linux1394-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
> On Aug 11 2014 00:54, Clemens Ladisch wrote:
>> The old driver configured nothing but the rate.  Is there any mechanism
>> to set the stream format?
>
> Yes. It's AV/C stream format information command.
> [...]
> But in this series of patches, I don't use this command. I expected the
> models to change stream format according to parameters in AMDTP packets
> such like the value of dbs field.

Apparently, the firmware doesn't support automatic format detection
completely, and requires this command for the 2ch 32/44.1 kHz modes.

(That 2ch at 96 kHz actually works is even more curious.  There already
is that bug regarding listing the seventh format; it's possible that
they completely forgot to report an eighth format.)


Regards,
Clemens



