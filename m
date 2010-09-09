Message-ID: <4C8926C7.9070309@s5r6.in-berlin.de>
Date: Thu, 09 Sep 2010 20:26:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: OHCI DMA 'page' sizes?
References: <4C7F8D57.4070305@ladisch.de> <4C87EEB6.9090403@s5r6.in-berlin.de>
	<4C888B33.3060800@ladisch.de>
In-Reply-To: <4C888B33.3060800@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Clemens Ladisch wrote:
>>> the To_Do Wiki page says that in some OHCI chips, the DMA units' page
>>> size appears to be restricted to 4096 bytes.
>>>
>>> The PCI Express 1.1 specification says:
>>> | Requests must not specify an Address/Length combination which causes
>>> | a Memory Space access to cross a 4-KB boundary.
>> Ah, OK.
>>
>>> OHCI does not use paging, so could it be possible that these chips do
>>> not align PCI Express requests correctly?
>>>
>>> I have not been able to find a similar restriction in the PCI spec.
>>>
>>> Which chips have this problem?
>> "The problem" is actually not as clearcut as the to-do item makes one believe.
>> (I wrote it up, perhaps in a weak moment.)
>>
>> First, there is https://bugzilla.kernel.org/show_bug.cgi?id=12725 "login into
>> firewire disk fails with 64K PAGE_SIZE kernel on ppc64".
> 
> Apparently, no PCIe involved.  (IIRC HyperTransport has 64-byte
> boundaries, but this should be handled by the HT/PCI bridge.)
> 
>> The other issue was back when we optimistically used dual-buffer IR DMA. A
>> libdc1394 user had trouble with an Agere FW643 whenever two or more streams
>> were received simultaneously (was it break-up of the streams, or image
>> corruption?) that vanished when we applied the universal IR trouble-shooter of
>> forcing packet-per-buffer IR DMA.  During that issue there was a little bit of
>> e-mail exchange with someone at LSI, via Jarod or Jay, I don't fully remember.
>> In that exchange, it was mentioned that I should make sure not to let buffers
>> cross 4k boundaries.
> 
> So there is a PCIe controller bug, as I suspected.

No, there was just an undiagnosed dualbuffer DMA issue.  (An issue with more
than one active IR DMA at a time, to be precise.)  The 4k thing was merely
mentioned in the e-mail exchange as one thing to keep an eye on.  I am pretty
sure that the reporter had 4k PAGE_SIZE, hence descriptor buffers and payload
buffers were 4k sized and 4k aligned.

>> I would have to dig through the mail archive, but I
>> think I missed to clarify whether that's data buffers or descriptor buffers.
> 
> All the controller's DMA units share the memory bus, so I'd assume that
> the FW643 has only one PCIe DMA unit, so the bug is likely to happen
> with all kinds of buffers.
> 
>> Anyway, it is probably reasonable to prevent at least descriptors to cross 4k
>> boundaries.  In light of the PCIe 1.1 restriction, a PCIe OHCI might be faced
>> with difficulties if it cannot read e.g. 16 bytes of a DMA program in one go.
>>
>> Hmm, on the other hand, since firewire-ohci allocates all descriptors with
>> 16-byte-alignment (as required anyway), at least 16-byte blocks will never
>> cross 4k even if PAGE_SIZE > 4k.
> 
> Any self-respecting controller should try to read the entire descriptor block
> in one request, if possible.
> 
> The first bug seems to indicate that the K2 problem happens with big
> data buffers.

In that bug, reading the config ROM and performing an SBP-2 management
transaction succeeded (login; i.e. ORB pointer write, transfer of the login
ORB by physical DMA, status reception) but a subsequent SCSI transaction timed
out (perhaps INQUIRY, perhaps a request after INQUIRY).

> Hmm, I don't think there would be noticeable performance degradations if
> the OHCI driver split up all buffers into 4K chunks.
> 
> 
> Regards,
> Clemens


-- 
Stefan Richter
-=====-==-=- =--= -=--=
http://arcgraph.de/sr/



