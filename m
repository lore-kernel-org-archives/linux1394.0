Message-ID: <43276CC3.20105@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ACPI S3 and ieee1394 don't get along
References: <200509131156.31914.lkml@kcore.org> <20050913102049.GA1876@elf.ucw.cz>
In-Reply-To: <20050913102049.GA1876@elf.ucw.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 17:22:21 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Cc: Pavel Machek <pavel@ucw.cz>, Jan De Luyck <lkml@kcore.org>

Pavel Machek wrote:
> Last time I checked, you could still break ohci1394 be repeatedly
> loading it and unloading it.

Do you have details available on that?

I never saw such a bug with the two PCI OHCI controllers I can currently 
test. I'm not running any isochronous applications though.
-- 
Stefan Richter
-=====-=-=-= =--= -===-
http://arcgraph.de/sr/



