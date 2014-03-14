Message-ID: <532381B7.3030903@ladisch.de>
Date: Fri, 14 Mar 2014 23:24:55 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [RFC] [PATCH] firewire-lib: add support for AV/C
	deferred transaction
References: <5323151D.3010706@sakamocchi.jp>
In-Reply-To: <5323151D.3010706@sakamocchi.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: "alsa-devel@alsa-project.org" <alsa-devel@alsa-project.org>, linux1394-devel@lists.sourceforge.net, "ffado-devel@lists.sf.net" <ffado-devel@lists.sf.net>

Takashi Sakamoto wrote:
> Can I request your comments about attached patch?
>
> This is for adding support of deferred transaction into
> snd-firewire-lib. I confirm some BeBoB devices use this type of
> transaction. If you have no negative comments, I'll add this patch for
> my series.

Looks OK.

> For 'undefined interval' between INTERIM and final response, I want to
> use 'FCP_TIMEOUT_MS' (=125msec) again. In specifications which I can
> read, there is no limit for this interval. But I need to promise to
> finish this function for callers.

In theory, a device that uses INTERIM is likely to need a larger timeout
than the FCP default, but as long as 125 ms works for those BeBoB devices,
increasing the timeout is not necessary.


Regards,
Clemens



