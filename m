Message-ID: <46602BFB.9040706@s5r6.in-berlin.de>
Date: Fri, 01 Jun 2007 16:23:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [3/3] 2.6.22-rc3: known regressions v2  (suspend, fw-ohci)
References: <465FED20.3090206@googlemail.com> <46600F34.8010404@googlemail.com>
In-Reply-To: <46600F34.8010404@googlemail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michal Piotrowski <michal.k.k.piotrowski@gmail.com>
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>, linux-usb-devel@lists.sourceforge.net, LKML <linux-kernel@vger.kernel.org>, Marcus Better <marcus@better.se>, "Rafael J. Wysocki" <rjw@sisk.pl>, Pavel Machek <pavel@ucw.cz>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, Linus Torvalds <torvalds@linux-foundation.org>, linux-pm@lists.linux-foundation.org

Michal Piotrowski wrote:
> Suspend
> 
> Subject    : 2.6.22-rc1 suspend to RAM problem
> References : http://permalink.gmane.org/gmane.linux.power-management.general/5819
> Submitter  : Marcus Better <marcus@better.se>
> Handled-By : Stefan Richter <stefanr@s5r6.in-berlin.de>
>              Kristian Høgsberg <krh@bitplanet.net>
> Status     : caused by fw-ohci module

A patch is now available and was tested by Marcus yesterday:
http://marc.info/?l=linux1394-devel&m=118060953728808

The patch is part of today's linux1394-2.6.git pull request.
-- 
Stefan Richter
-=====-=-=== -==- ----=
http://arcgraph.de/sr/



