Message-ID: <470B1D58.6000905@s5r6.in-berlin.de>
Date: Tue, 09 Oct 2007 08:19:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PATCH Re: Firewire locking problem
References: <b3998a500710080618t46eddf7ah7e64b3d297ff8218@mail.gmail.com>
	<20071008210029.GA19900@redhat.com>
	<470AAF27.2060105@s5r6.in-berlin.de>
In-Reply-To: <470AAF27.2060105@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: fedora-test-list@redhat.com, linux1394-devel@lists.sourceforge.net

I wrote:
> Jay Fenlason wrote:
>> I don't see a compelling reason to do the wake_up... inside the lock,
> ...reordering this doesn't change anything.

PS:  This aside I agree that the wake_up_ can be moved out of the locked
section.
-- 
Stefan Richter
-=====-=-=== =-=- -=--=
http://arcgraph.de/sr/



