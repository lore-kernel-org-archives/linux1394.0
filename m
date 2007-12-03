Message-ID: <475367E7.4010607@redhat.com>
Date: Sun, 02 Dec 2007 21:20:23 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack), version
	2
References: <47506052.6030400@redhat.com> <47507791.1090107@s5r6.in-berlin.de>
	<4751D533.2070501@s5r6.in-berlin.de>
In-Reply-To: <4751D533.2070501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Stefan Richter wrote:
>> Looks good at first glance.  I will test it at the weekend and then
>> probably let it have a spin in the next -mm iteration (due next
>> Wednesday or so), and if that works out OK, submit to Linus.
> 
> Before that, we need to resolve the newly introduced problem with OHCI
> 1.1 dualbuffer reception.

Gah. Sorry about that, until Thursday, there wasn't any code that would 
have made any difference on 1.1 chipsets, so testing on 'em wasn't even 
on my mind. I see exactly what is happening though -- 
find_branch_descriptor is returning d + z - 1 in the dual-buffer case in 
places where it should be returning d, because z = 2, but its not an 
immediate descriptor. I'll whip up a fix shortly.

-- 
Jarod Wilson
jwilson@redhat.com




