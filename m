Message-ID: <530369E3.1020408@hurleysoftware.com>
Date: Tue, 18 Feb 2014 09:10:43 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: Fix config ROM overwrite race
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
	<1392396745-4279-1-git-send-email-peter@hurleysoftware.com>
	<611df9cbfde2cc5ff37b75b306afb9ba@gatzka.org>
In-Reply-To: <611df9cbfde2cc5ff37b75b306afb9ba@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On 02/18/2014 04:57 AM, Stephan Gatzka wrote:
> Hi Peter,
>
>> Does the patch below fix your observable error?
>
> unfortunately not. In addition, we now get CRC errors for several config ROMs.

Right. A read of the config ROM (block or by quadlet) that takes place after the
config ROM is swapped, but before the bus_reset_work corrects the image, reads a
config ROM with a 0 header quadlet.

A 0 header quadlet is a special and complete config ROM which indicates the
node is still initializing.

[    Granted, my reading of IEEE 1212 suggests the node is not supposed to enable
      access to other addresses within the config ROM during initialization (ie.,
      while the header quadlet is 0).  IEEE 1212 further goes on to describe a
      _minimal_ config ROM format (where the bus_info_length field of the config
      ROM header is 1 and the crc + crc_length is a company id). This further
      suggests that successful read requests to the config ROM addresses other
      than the header quadlet imply that the node is no longer initializing.
]

So two questions:
1) Can you alter the reader to retry crc errors and reads where the header quadlet is 0?
2) How were you not getting crc errors with not-byte-swapped reads of rom[0] & rom[2]?

> Please note that we have upto 30 firewire nodes on a single bus.
>
> Let me investigate the stuff a bit further, I think in 2 weeks I will come
> up with a solution that at least works reliable in my scenario.

Ok.

Regards,
Peter Hurley




