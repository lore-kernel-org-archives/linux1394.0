Message-ID: <487D9306.1070200@s5r6.in-berlin.de>
Date: Wed, 16 Jul 2008 08:19:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Packet-per-buffer support
References: <1216186903.5831.18.camel@pisces.mit.edu>
In-Reply-To: <1216186903.5831.18.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> The concatenation is essentially a series of memcopies that walk through
> the packet payloads.  In the best case (all packets are equal size and
> fill the buffers), it does no work.  In the worst case (packets of
> varying size), it has to memcpy every byte in the payload before
> presenting it to the user.

Could mmap()'s mapping be manipulated to reduce memcopies/ memmoves?
-- 
Stefan Richter
-=====-==--- -=== =----
http://arcgraph.de/sr/



