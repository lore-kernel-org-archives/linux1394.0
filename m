Date: Tue, 27 Jan 2015 09:35:46 +1030
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: [FFADO-devel] [RFC][PATCH 00/13] alsa-tools: libhinawa for
	control applications of FireWire devices
Message-ID: <20150126230546.GF6483@marvin.atrad.com.au>
References: <1422185674-16431-1-git-send-email-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <1422185674-16431-1-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Hi Takashi S

On Sun, Jan 25, 2015 at 08:34:21PM +0900, Takashi Sakamoto wrote:
> This is RFC for a new library into alsa-tools.
> 
> ALSA in Linux 3.16 or later extends a support for FireWire sound devices.
> Currently ALSA drivers supports streaming functionality only, while
> most of these devices require software implementation to control its
> internal DSP. The way to achieve this is to transfer byte sequence to
> the unit and wait byte sequence which the unit transfers if required.

By way of clarifying the intent here, this library seems to exist to funnel
arbitary async transactions through the alsa kernel module.  This covers the
case whereby the streaming component (in the kernel) influences the way
these commands are carried out, or when an ARM handler (which by definition
must be a centralised resource) forms an integral part of the data exchange. 
Is this more or less correct?

Regards
  jonathan



