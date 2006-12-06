Message-ID: <59ad55d30612061243x6bd2d226r486e857ecbe0231e@mail.gmail.com>
Date: Wed, 6 Dec 2006 15:43:35 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [ANNOUNCE] New firewire stack
In-Reply-To: <457678F8.5080503@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <200612060034.kB60YnPE000349@turbo.physics.adelaide.edu.au>
	<457678F8.5080503@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: mhaenel@baumeroptronic.de, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

On 12/6/06, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
> Video1394 is another matter. If ABI compatibility or at least API
> compatibility can be maintained at the level of libdc1394, video1394's
> ABI could be replaced by a new one, in my uninformed opinion.

If pressed, I think I could do a thin video1394 compatibility driver.
The iso api I'm providing is close to the video1394 ioctl API, and it
should be possible to translate the ioctls to work with the in-kernel
streaming infrastructure.  However, libdc1394 (the biggets video1394
user) has an ieee1394 abstraction layer (since they run on Mac OS X
too, now) so adding support for the new stack is probably better done
as a new libdc1394 iso backend.

Kristian



