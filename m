Message-ID: <45D637C0.3080909@joow.be>
Date: Sat, 17 Feb 2007 00:01:20 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Juju isochronous receive
References: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
In-Reply-To: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> Hello,
> 
 > [...]
 >
> All in all it's pretty flexible and efficient.  Applications control
> how much they want to pre-buffer and how often and when they want
> interrupts.  Data is DMA'ed directly into or out from the mmapped
> buffer without the CPU touching the data.  For reception, we can strip
> off a user define number of quadlets allowing applications to assemble
> IIDC and DV frames and audio stream in memory without CPU
> intervention.
> 

 From what I can tell at first review, this looks great. I can't wait to 
start using this, as I expect it to boost performance quite a lot in our 
application.

Thanks,

Pieter



