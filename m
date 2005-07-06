Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42CC1E97.4030208@s5r6.in-berlin.de>
References: <14669C437B5AFC80D319380C@[10.0.0.14]> <42CC1E97.4030208@s5r6.in-berlin.de>
Message-Id: <c231c2511ed4079381626aca4d3f0ff6@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: Isoch data length in header
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 11:27:23 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Jul 6, 2005, at 11:10, Stefan Richter wrote:

> Kenneth Porter wrote:
>> Does the length in the isoch header include the header and 2 CRC 
>> quadlets? I've been assuming it doesn't and only includes the 
>> payload.
>
> The spec says the header's data_length component specifies the size of 
> the "data field". The data_CRC quadlet is not part of the "data 
> field". Your assumption is correct.

And off topic, but related, and just for clarification, when setting up 
the packet size for an iso recv channel that uses DMA_DEFAULT (Packet 
per buffer), your packetWidth should be set to data_length + 8 (the 
crc, etc.).

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




