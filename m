Message-ID: <4581D07C.2030802@s5r6.in-berlin.de>
Date: Thu, 14 Dec 2006 23:30:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci 1394 on Window XP failed to read from my driver
References: <4581D960.4000504@ampex.com>
In-Reply-To: <4581D960.4000504@ampex.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li Juen Hwang <lwen@ampex.com>
Cc: linux1394-devel@lists.sourceforge.net

Li Juen Hwang wrote:
>     i developed a 1394a driver for our product, a disk module.
>     When i connected our module to ohci 1394a on Window XP,
>     Window complained that it fails to read the following addresses
>     from my 1394:
> 
>     0xFFFFF0F00614
>     0xFFFFF0F005xx
>     0xFFFFF0F00100
> 
>     Is this a legal access? Should my driver support it? I can't find
>     any book/papers describes the content in the above address range.

I am not familiar with these addresses either, but I don't know
most of the common protocols anyway. You should check two things:
 - The register ranges given by the protocol specification you are
   implementing. (What protocol is it?)
 - The contents of the configuration ROM of your device. I.e. make
   sure that there is nothing erroneously pointing to those offsets.
-- 
Stefan Richter
-=====-=-==- ==-- -===-
http://arcgraph.de/sr/



