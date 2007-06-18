Message-ID: <4676B3FD.9010604@s5r6.in-berlin.de>
Date: Mon, 18 Jun 2007 18:34:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/5] firewire: fw-sbp2: let SCSI shutdown commands	through
	before logout
References: <tkrat.b43f5b2b920f45c6@s5r6.in-berlin.de>	
	<tkrat.86a8cf28dc784b39@s5r6.in-berlin.de>
	<1182180417.7928.13.camel@hinata.boston.redhat.com>
In-Reply-To: <1182180417.7928.13.camel@hinata.boston.redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

Kristian Høgsberg wrote:
> On Sun, 2007-06-17 at 23:52 +0200, Stefan Richter wrote:
>> This affects of course only the "soft shutdown" case, e.g. "modprobe
>> -r
>> firewire-sbp2", while it doesn't matter for hot unplug.
> 
> Isn't this done when we remove the host?

Yes, we only need to defer the logout until after the host is removed.
I'll send updates to patch 2/5 and 3/5 in an hour which kick out the
sd->sdev member which I added in 2/5.

Of course all of this will be touched soon again when multi-LU support
is implemented.
-- 
Stefan Richter
-=====-=-=== -==- =--=-
http://arcgraph.de/sr/



