Message-ID: <550BF1F7.7010801@ladisch.de>
Date: Fri, 20 Mar 2015 11:09:59 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] [FFADO-devel] [RFC][PATCH 00/13] alsa-tools:
	libhinawa for control applications of FireWire devices
References: <1422185674-16431-1-git-send-email-o-takashi@sakamocchi.jp>
	<550BE82A.7090901@gmail.com>
In-Reply-To: <550BE82A.7090901@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Zammit <damien.zammit@gmail.com>
Cc: alsa-devel@alsa-project.org, tiwai@suse.de, perex@perex.cz, ffado-devel@lists.sf.net, linux1394-devel@lists.sourceforge.net

Damien Zammit wrote:
> Why can't we just use the proven alsa-mixer control system for all this?

This does not prevent implementing ALSA userspace controls, which are
stored and accessed like 'real' hardware controls.


Regards,
Clemens



