Message-ID: <4FE46EFD.7010408@ladisch.de>
Date: Fri, 22 Jun 2012 15:11:25 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: suggestion to change 2 things in libraw1394's isochronous buffer
	handling
References: <20120622144801.47c9866a@darkhorse>
	<20120622140723.5e7d18db@stein> <4FE46451.4000708@ladisch.de>
	<20120622165226.3ac8793b@darkhorse>
In-Reply-To: <20120622165226.3ac8793b@darkhorse>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Igor Kuzmin <parafin@ximea.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Igor Kuzmin wrote:
> Clemens Ladisch <clemens@ladisch.de> wrote:
>> The only reasonable reason for rounding to a power of two (instead of
>> something smaller like the cache line size) is to avoid having packets
>> that cross a page boundary.  The OHCI driver should handle this
>> correctly, but I know of no driver or application that would use this,
>> so it's rather untested.
>
> Since we use it and so tested it, I can say that it works with new
> Firewire stack.

What I intented to mention is that it's untested with all the stupid
controllers out there.  OTOH, this is presumable used by many Windows
drivers, so hardware should get this correct.


Regards,
Clemens



