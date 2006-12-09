Message-ID: <59ad55d30612091115p164e48c4rc5de303e2ad9a0f3@mail.gmail.com>
Date: Sat, 9 Dec 2006 14:15:31 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [ANNOUNCE] New firewire stack
In-Reply-To: <457858F5.9000805@monom.org>
MIME-Version: 1.0
References: <200612062248.kB6Mm6YH014957@turbo.physics.adelaide.edu.au>
	<457858F5.9000805@monom.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: mhaenel@baumeroptronic.de, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, Jonathan Woithe <jwoithe@localhost>

On 12/7/06, Daniel Wagner <wagi@monom.org> wrote:
...
> The device discovering code from freebob uses raw1394_read,
> read1394_write from libraw1394 and avc1394_transaction_block2 from
> libavc1394 only. I don't see any problems to move to another interface.
> It's fairly simple.

Yeah, I looked that part of freebob, it's mostly contained in a couple
of files.  A straight port would just use a readdir on /dev and
possibly inotify to discover new nodes.  Or maybe HAL.  Instead of
reading the config rom using raw1394_read, use the ioctl that returns
the kernels cached version of the devices config rom.  From there on,
the rest of freebob should basically just work, including the rom
parsing code.

> The difficult part is the ISO streaming. Pieter has done most stuff
> there and knows therefore best.
> One of my point on wish list is though to get the best possible
> performance :) I have the impression that the current stack uses too
> many cpu cycles for streaming.

Well, with audio you have to touch every sample to prepend the
per-sample header bits, but the streaming driver should definitely
ease the load by prepending/stripping the cip headers.

> BTW, the per node thing is definitely a neat idea!

Great, yeah, I think it should be really useful.

cheers,
Kristian



