Message-ID: <43E6650C.1090407@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC 4/4] firewire: add mem1394
References: <1138919238.3621.12.camel@localhost>	<1138920185.3621.24.camel@localhost>	<20060205004327.78926498.akpm@osdl.org> <p73lkwplfw8.fsf@verdi.suse.de>
In-Reply-To: <p73lkwplfw8.fsf@verdi.suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 12:54:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andi Kleen <ak@suse.de>
Cc: Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Andi Kleen wrote:
> BenH's firescope tool does this already using raw1394
> (I have it working now on x86-64 too). I dont quite see the point
> of adding another kernel driver for it though. This can be all
> done fine in userspace.

The point is to provide an interface like /dev/mem in order to use a 
wider range of debug/ forensics/ hacker tools than specialized 
libraw1394 clients. Sure enough, the benefit is small, but so is this 
driver's code footprint.
-- 
Stefan Richter
-=====-=-==- --=- --=-=
http://arcgraph.de/sr/



