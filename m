Message-ID: <59ad55d30701151330v1cb3c23bh6d81490da6518015@mail.gmail.com>
Date: Mon, 15 Jan 2007 16:30:22 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 0/3] firewire: three trivial patches
In-Reply-To: <tkrat.1c88d26f26d6a7ac@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.1c88d26f26d6a7ac@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 1/14/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> 1/3 firewire: mark some structs const

Cool.

> 2/3 firewire: whitespace adjustments

Hmm, nice.  I though I'd lindent'ed the entire stack before
submission, but maybe I missed the header files.

> 3/3 firewire: comma after last enum item or initializer

Oh ok, is that kernel convention?  Fine with me, though I did notice
there was a sysfs attribute initializer that didn't have any space
inside the braces - since we're nitpicking, we should fix that too.

> I'm sure this will collide with what you did in the meantime.

Ugh, hehe, well I didn't get much done during christmas and new years
and I've been side tracked at work for the last few days, so not much
have happened.  You can just apply these to your ieee1394 tree, I'll
pull from that and send my bus management work once I get it merged.

thanks,
Kristian



