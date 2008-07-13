Message-ID: <487A50E1.6060103@joow.be>
Date: Sun, 13 Jul 2008 21:00:49 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>	
	<4879DCAA.3080707@joow.be>
	<1215966278.17963.45.camel@pisces.mit.edu>
In-Reply-To: <1215966278.17963.45.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Sun, 2008-07-13 at 12:44 +0200, Pieter Palmers wrote:
>> David Moore wrote:
>>> To refresh your memory, struct fw_cdev_create_iso_context has a field
>>> "header_size" which contains the number of bytes of header to store for
>>> each iso packet.  If header_size (call it N) is 0, no header is saved.
>>> If N=4, the header for each iso packet is saved.  If N > 4, then N-4
>>> bytes are taken from each payload and stored with the header.  I don't
>>> know of any application that actually uses that third option (please
>>> tell me if there is one).
>> It depends on what you define as "ISO header". What FFADO (and any other 
>> IEC61883 application AFAIK) use is: the first two quadlets of an ISO 
>> packet (len/tag/channel/tcode/sy and header_CRC), and then the next two 
>> quadlets as the IEC61883 header.
>>
> 
> Sorry, I should have been more clear that I'm using the language from
> the OHCI spec.  So by header I mean "len/tag/channel/tcode/sy".  By
> timestamp I mean the cycle time that OHCI saves when a packet is
> received.
> 
> IEC61883 header would be "payload" from my perspective.
> 
>>  From this I understand that the ISO header you mean is the first 
>> quadlet of the IEC-61883 CIP. I would think that the only sensible use 
>> of header-stripping is to strip both the 'header' AND the timestamp.
>>
>> For audio/midi applications doing so would result in a continuous buffer 
>> that has the interleaved format as supported by most audio API's.
>>
>> So to summarize: what we'll be using is the mode where the CIP header 
>> would be stripped from the packets into a separate buffer.
>>
> 
> Okay, if I understand correctly, this would be N=12 for the old
> semantics, and N=16 for the new semantics that I'm suggesting.
> 
> At the moment, I believe FFADO and libiec61883 use libraw1394 entirely
> for getting access to firewire and don't use the juju API directly.  Is
> that correct?  If so, there will be no change from your perspective,
> other than the ability to add new APIs to libraw1394 in the future that
> would allow you to get a more accurate cycle time for received packets.

At the moment this is true, but the libraw1394 API really isn't that 
suited for us. I'll gladly go for a better API, but time is a limiting 
factor here.

Greets,

Pieter



