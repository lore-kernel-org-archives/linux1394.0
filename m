Message-ID: <41578364.3080109@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] Fixes and enhancements to nosy
References: <20040914160900.GM25801@conscoop.ottawa.on.ca> <41473128.4030305@bitplanet.net> <20040914180906.GU25801@conscoop.ottawa.on.ca> <414750DA.7010505@bitplanet.net> <20040924191634.GN4273@conscoop.ottawa.on.ca>
In-Reply-To: <20040924191634.GN4273@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 26 21:38:55 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <linux1394@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
>>>>I also added kernel level timestamping and rewrote the packet decoding a 
>>>>bit.  Could you try to check out the latest version and adjust your 
>>>>changes to that code?
> 
> 
> Mostly done.
> 
> My timestamping was to print seconds, but I like having usec as well.
> I'll add seconds when I have time - I'm a bit unclear on exactly how
> the timestamp gets added to the packet and need to figure it out...

The timestamp is added in the interrupt handler in the kernel module, 
line 422 in nosy.c.  The call to do_gettimeofday() gets the time of 
arrival for the packet with very little lag.  If this is done in 
userspace it's much  less precise and will require an extra syscall per 
packet.  The current timestamping just saves the tv_usec field as the 
first quadlet of the packet written to userspace, but it should be 
pretty trivial to also add the tv_sec field if you want seconds too.

> I'm not sure I like the new decoding mechanism as much.  It was a lot
> harder to work with than the old one and I have _no idea_ how to add
> locking support (since which fields are in a lock depends on both
> data_length and ext_tcode).

The idea of the new decoding logic is that it's a logical description of 
the packet contents instead of just some code that prints out a 
representation of the packet.  But I do agree that the output is 
probably not as good as with the old hardcoded decoder.  I'm not too 
happy about the 'option_quick' global variable which basically splits 
the code in two halves, though. I'd rather see a format string approach, 
something like

   "%4{tcode} %{src_phy_id} > %{dst_phy_id}: %{data} (%{data_length})"

where 4 is the field width and %{foo} refers to a packet_field named 
"foo".  I could imagine extending this to allowing packet field 
definitions and format strings in a config file, which would make it 
possible add new packet formats by just changing the config file.

Or as an alternative, if you want to add back the old decode function 
with lock support and an option that toggles between that and the 
current decode_link_packet() in print_packet(), I think that would be an 
good short term solution.

> Anyway, patches to follow...

Thanks, except for the "quick output" patch, I applied them with some 
modifications.  I've made a 0.3 release with those changes.

Cheers,
Kristian



