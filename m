Message-ID: <487A5049.60305@joow.be>
Date: Sun, 13 Jul 2008 20:58:17 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>
	<4879DCAA.3080707@joow.be> <4879EBF4.5020707@s5r6.in-berlin.de>
In-Reply-To: <4879EBF4.5020707@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> What FFADO (and any other IEC61883 application AFAIK) use is: the 
>> first two quadlets of an ISO packet (len/tag/channel/tcode/sy and 
>> header_CRC), and then the next two quadlets as the IEC61883 header.
>>
>> I guess that the first two quadlets are automatically provided by the 
>> 1394 stack, since AFAIK they are processed and stripped from the 
>> payload by the OHCI hardware.
>>
>> The next two quadlets we need form the "Two-quadlet CIP header", 
>> containing things like the data block size, data block count and SYT 
>> timestamp.
> 
> Do you only require the SYT time stamp in the CIP header?  (I.e. the 
> cycle time which matches the "presentation time" of the frame.)  AFAIU 
> David wants to add the OHCI time stamp == cycle time at which the packet 
> was received by the OHCI link layer controller.

Having both would be brilliant. The amount of code I currently have to 
achieve that is pretty ridiculous.

Pieter



