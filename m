Message-ID: <47343F2B.5000105@joow.be>
Date: Fri, 09 Nov 2007 12:06:19 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: ffado kernel interface (was Re: [PATCH] firewire: fw-ohci: log
	a note about unsupported features)
References: <tkrat.1dcf589cd9600ca0@s5r6.in-berlin.de>
	<4725C209.5040109@joow.be> <473389FF.7090503@s5r6.in-berlin.de>
In-Reply-To: <473389FF.7090503@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter,
> 
> which interface does ffado use?  libraw1394, raw1394, video1394...?
> I take it from the FAQ at ffado.org that you go through libraw1394, right?

Currently we use libraw1394 and the old stack.

On the long run (i.e. the new stack) I think we will start using a more 
'raw' access to the device files since the ISO paradigm of libraw makes 
life very difficult if you want low latency. I want direct (zero-copy) 
access to the DMA buffers, and AFAIK the new stack provides this but 
does not expose it through libraw. I was thinking of doing all 
'management' type tasks through libraw and using direct access for the 
streaming. If I'm wrong about the library API for the new stack, things 
change of course.

In any case support for the new stack is for post FFADO 2.0.

Greets,

Pieter



