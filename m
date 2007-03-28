Message-ID: <460AA2E6.9000807@joow.be>
Date: Wed, 28 Mar 2007 19:16:22 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Reg. Mutiple Channel Recv Mode.
References: <A23A58A8CC5ED24EB7A3A44D059C0DD330033A@blr-m3-msg.wipro.com>
	<59ad55d30703280859i19b1075bxd7209384f8c4c1ef@mail.gmail.com>
In-Reply-To: <59ad55d30703280859i19b1075bxd7209384f8c4c1ef@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: "dilip.vamanan@wipro.com" <dilip.vamanan@wipro.com>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Kristian Høgsberg wrote:

>On 3/28/07, dilip.vamanan@wipro.com <dilip.vamanan@wipro.com> wrote:
>  
>
>> Hello Friends,
>>
>>      I am planning to use the linux1394 drivers for hobby project. I
>>receive the Isochronous data coming from the AV harddisk using
>>"raw1394_iso_recv_init", DMA receive Mode. The driver behaves perfectly and
>>I am able to see real time streaming video on the screen.
>>
>>     Now I am planning to support two AV HDDs at the same time. So I decided
>>to go for "raw1394_iso_multichannel_recv_init". From the
>>API documentation, I cannot go for the DMA receive mode here. So the data
>>may be coming in the user application lately. Is their any specific reason
>>by which we cannot use Mapped Memory here ?
>>    
>>
As far as I know, DMA memory mapping is always used by raw1394. The 
difference between the modes is that one is 'DMA buffer fill' and the 
other is 'packet per (DMA) buffer'.

The OHCI spec says: "A context to be enabled for multiChanMode, shall 
also be enabled for bufferFill and isochHeader modes. If multiChanMode 
is enabled without bufferFill and isochHeader, the resulting behavior is 
undefined."

For more info see: 
http://download.intel.com/technology/1394/download/ohci_11.pdf
Receive modes: page 151-...
Multichannel receive: page 159-...

>The multichannel receive mode isn't really useful for streaming, it's
>typically just used for async stream packets.  What I'd suggest is to
>just use two raw1394handle_t's and receive one stream to one handle
>and the other stream to the other handle.
>  
>
It might be inefficient, but you could use multichannel mode to avoid 
running out of receive DMA contexts.

Pieter





