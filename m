Message-ID: <47E78377.1040101@s5r6.in-berlin.de>
Date: Mon, 24 Mar 2008 11:33:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso transmit cycle skip patch
References: <47E18163.1080200@joow.be> <47E780CF.9040609@s5r6.in-berlin.de>
In-Reply-To: <47E780CF.9040609@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> The dma_mode field of this struct could be used to set a  "retransmit
> after FIFO underflow" flag.

Better choice of terms:  Requeue after FIFO underflow.
-- 
Stefan Richter
-=====-==--- --== ==---
http://arcgraph.de/sr/



