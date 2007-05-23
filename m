Message-ID: <59ad55d30705221757h7ca15771v1a5c0e822cadcdac@mail.gmail.com>
Date: Tue, 22 May 2007 20:57:22 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] Add missing byteswapping for receive DMA programs.
In-Reply-To: <46537AA7.4060009@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <11798745482576-git-send-email-krh@redhat.com>
	<46537AA7.4060009@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 5/22/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Applied to linux1394-2.6.git master.  I can't test it, but am under the
> impression I should include this in the next batch of -rc fixes...?

Sorry, should have explained it a bit.  The missing byteswap makes
async receive dma stop working after receiving the first page of data
on big endian platforms, which makes the stack essentially useless.
If we can get this into the next rc pull that'd be great.

Now that this is done, I'll try to come up with a suspend/resume patch
so we can try to get that working.

cheers,
Kristian



