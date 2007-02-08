Message-ID: <59ad55d30702081343m53d9f37ew4befcbbc3f9aa691@mail.gmail.com>
Date: Thu, 8 Feb 2007 16:43:55 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: New juju patch series
In-Reply-To: <45CB92CF.80604@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <59ad55d30702061201j4f31b1fdq512775c39d26af26@mail.gmail.com>
	<45CB92CF.80604@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, zaitcev@redhat.com

On 2/8/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Worked for me in a brief runtime test on a VIA card. BTW, the 1394a
> async bandwidth improvement from your previous submission deserves a
> special mention here.
>
> I committed the series to linux1394-2.6.git with two small changes:
>   - use atomic_inc_return in patch 9/11
>   - trailing whitespace stripped off patch 1/11 and 3/11
> Hope it's OK.

That's great, thanks a lot.  I didn't benchmark the non-stop async
receive dma work, but I guess it should provide some speedup.  I have
a couple of patches here that make the async transmit DMA non-stop by
sharing a lot of the DMA descriptor logic with the iso transmit DMA
code.  It's a better way to handle the async transmit DMA, and it
might give another speedup, but it's not done yet and I've gone back
to finishing up iso receive now.

cheers,
Kristian



