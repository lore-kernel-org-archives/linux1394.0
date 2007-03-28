Message-ID: <59ad55d30703280859i19b1075bxd7209384f8c4c1ef@mail.gmail.com>
Date: Wed, 28 Mar 2007 11:59:31 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: Reg. Mutiple Channel Recv Mode.
In-Reply-To: <A23A58A8CC5ED24EB7A3A44D059C0DD330033A@blr-m3-msg.wipro.com>
MIME-Version: 1.0
References: <A23A58A8CC5ED24EB7A3A44D059C0DD330033A@blr-m3-msg.wipro.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "dilip.vamanan@wipro.com" <dilip.vamanan@wipro.com>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On 3/28/07, dilip.vamanan@wipro.com <dilip.vamanan@wipro.com> wrote:
>  Hello Friends,
>
>       I am planning to use the linux1394 drivers for hobby project. I
> receive the Isochronous data coming from the AV harddisk using
> "raw1394_iso_recv_init", DMA receive Mode. The driver behaves perfectly and
> I am able to see real time streaming video on the screen.
>
>      Now I am planning to support two AV HDDs at the same time. So I decided
> to go for "raw1394_iso_multichannel_recv_init". From the
> API documentation, I cannot go for the DMA receive mode here. So the data
> may be coming in the user application lately. Is their any specific reason
> by which we cannot use Mapped Memory here ?

The multichannel receive mode isn't really useful for streaming, it's
typically just used for async stream packets.  What I'd suggest is to
just use two raw1394handle_t's and receive one stream to one handle
and the other stream to the other handle.

Kristian



