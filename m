Message-ID: <457858F5.9000805@monom.org>
Date: Thu, 07 Dec 2006 19:09:57 +0100
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <200612062248.kB6Mm6YH014957@turbo.physics.adelaide.edu.au>
In-Reply-To: <200612062248.kB6Mm6YH014957@turbo.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, mhaenel@baumeroptronic.de, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

> I don't think anything in freebob uses the iso IO stuff - we either use
> async read/write for register modifications or iso streaming for the actual
> audio data.  Pieter and Daniel would be in a better position to comment on
> this though since they are the ones who wrote the low-level management code
> in freebob.

The device discovering code from freebob uses raw1394_read, 
read1394_write from libraw1394 and avc1394_transaction_block2 from 
libavc1394 only. I don't see any problems to move to another interface. 
It's fairly simple.

The difficult part is the ISO streaming. Pieter has done most stuff 
there and knows therefore best.
One of my point on wish list is though to get the best possible 
performance :) I have the impression that the current stack uses too 
many cpu cycles for streaming.

BTW, the per node thing is definitely a neat idea!

cheers,
daniel



