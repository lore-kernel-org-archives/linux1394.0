Message-ID: <46600F34.8010404@googlemail.com>
Date: Fri, 01 Jun 2007 14:21:08 +0200
MIME-Version: 1.0
Subject: Re: [3/3] 2.6.22-rc3: known regressions v2
References: <465FED20.3090206@googlemail.com>
In-Reply-To: <465FED20.3090206@googlemail.com>
From: Michal Piotrowski <michal.k.k.piotrowski@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>, "art@usfltd.com" <art@usfltd.com>, linux-usb-devel@lists.sourceforge.net, discuss@x86-64.org, Greg Kroah-Hartman <gregkh@suse.de>, LKML <linux-kernel@vger.kernel.org>, Marcus Better <marcus@better.se>, "Rafael J. Wysocki" <rjw@sisk.pl>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Pavel Machek <pavel@ucw.cz>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, linux-pm@lists.linux-foundation.org, Ioan Ionita <opslynx@gmail.com>, Andi Kleen <ak@suse.de>

Hi all,

Here is a list of some known regressions in 2.6.22-rc3.

Feel free to add new regressions/remove fixed etc.
http://kernelnewbies.org/known_regressions



Suspend

Subject    : 2.6.22-rc1 suspend to RAM problem
References : http://permalink.gmane.org/gmane.linux.power-management.general/5819
Submitter  : Marcus Better <marcus@better.se>
Handled-By : Stefan Richter <stefanr@s5r6.in-berlin.de>
             Kristian Høgsberg <krh@bitplanet.net>
Status     : caused by fw-ohci module



USB

Subject    : usb hotplug/udev cannot correctly register usb/scanners
References : http://lkml.org/lkml/2007/5/15/205
Submitter  : art@usfltd.com <art@usfltd.com>
Status     : Unknown



x86-64

Subject    : x86-64 2.6.22-rc2 random segfaults
References : http://lkml.org/lkml/2007/5/24/275
Submitter  : Ioan Ionita <opslynx@gmail.com>
Status     : Unknown



Regards,
Michal

--
"Najbardziej brakowało mi twojego milczenia."
-- Andrzej Sapkowski "Coś więcej"




