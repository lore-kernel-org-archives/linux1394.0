Subject: Re: [PATCH 2/5] firewire: fw-sbp2: let SCSI shutdown commands
	through before logout
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
In-Reply-To: <tkrat.86a8cf28dc784b39@s5r6.in-berlin.de>
References: <tkrat.b43f5b2b920f45c6@s5r6.in-berlin.de>
	<tkrat.86a8cf28dc784b39@s5r6.in-berlin.de>
Date: Mon, 18 Jun 2007 11:26:57 -0400
Message-Id: <1182180417.7928.13.camel@hinata.boston.redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

On Sun, 2007-06-17 at 23:52 +0200, Stefan Richter wrote:
> This affects of course only the "soft shutdown" case, e.g. "modprobe
> -r
> firewire-sbp2", while it doesn't matter for hot unplug.

Isn't this done when we remove the host?

Kristian





