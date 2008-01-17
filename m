Message-ID: <478FB116.7060604@joow.be>
Date: Thu, 17 Jan 2008 20:48:38 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: userspace API documentation update
References: <1197881577.4549.24.camel@pisces.mit.edu>
	<478FA932.4000001@s5r6.in-berlin.de>
In-Reply-To: <478FA932.4000001@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, David Moore <dcm@MIT.EDU>

Stefan Richter wrote:
> David Moore wrote on 2007-12-17:
>> This patch includes only documentation updates for the userspace header
>> include/linux/firewire-cdev.h.  Specifically, it flushes out the docs
>> for the isochronous send and receive queues.
>>
>> My goal is to define exactly what the semantics of this interface are,
>> so we can then update both the driver and existing applications to
>> conform to the spec.  The documentation I have written here should match
>> the semantics already used by libraw1394 in its use of Juju.  libdc1394
>> does not currently conform, and if these specs are approved, libdc1394
>> would be updated to match.
>>
>> Another goal is to ensure that a OHCI 1.0 controller can fully implement
>> a DMA program specified by this interface without having to resort to
>> memcpy or other inefficiencies.
>>
>> The existing code in fw-ohci.c does not fully match this specification
>> yet.  In particular, I have added information about the isochronous
>> timestamp header that is not implemented in fw-ohci.c.  Also, I have
>> more tightly defined the relationship of the header_size and header
>> length fields.
>>
>> Signed-off-by: David Moore <dcm@acm.org>
> 
> Does anybody have comments on this patch?

I haven't been able to look at it yet, but I'd really like to. But it 
seems that David has some changes in mind so I'll try and catch those.

Greets,

Pieter

> 
> If not, I take it that everybody is very happy with all of this.  :-)
> Thanks to everybody who looks at this.  You all know that I can't do it
> for you, as inexperienced as I am WRT isochronous protocols.
> 
> David, Kristian, shall I retain this patch in linux1394-2.6.git until
> somebody added the timestamp feature to fw-ohci according to this ABI
> spec?  Seems not quite right to me to push it to Linus earlier than
> that.  (I actually haven't committed the patch yet; it was sitting in my
> inbox in anticipation of reviews.)
> 
>> ---
>>  include/linux/firewire-cdev.h |   71 +++++++++++++++++++++++++++++++++++++---
>>  1 files changed, 65 insertions(+), 6 deletions(-)
>>
>> diff --git a/include/linux/firewire-cdev.h b/include/linux/firewire-cdev.h
>> index 0f0e271..6af7b2e 100644
>> --- a/include/linux/firewire-cdev.h
>> +++ b/include/linux/firewire-cdev.h
>> @@ -351,7 +351,8 @@ struct fw_cdev_remove_descriptor {
>>  /**
>>   * struct fw_cdev_create_iso_context - Create a context for isochronous IO
>>   * @type:	%FW_CDEV_ISO_CONTEXT_TRANSMIT or %FW_CDEV_ISO_CONTEXT_RECEIVE
>> - * @header_size: Header size to strip for receive contexts
>> + * @header_size: Header size to strip for receive contexts.  The only valid
>> + * 		values are 0, 4, or 8.
>>   * @channel:	Channel to bind to
>>   * @speed:	Speed to transmit at
>>   * @closure:	To be returned in &fw_cdev_event_iso_interrupt
>> @@ -363,6 +364,13 @@ struct fw_cdev_remove_descriptor {
>>   * for either sending or receiving.  It is bound to a specific isochronous
>>   * channel.
>>   *
>> + * For a receive context, header_size determines the number of isochronous
>> + * header bytes that will be saved for each packet.  0 means that no header
>> + * data will be retained.  A value of 4 saves the isochronous header quadlet
>> + * which includes packet length, tag, channel, tcode, and sy.  A value of
>> + * 8 saves the isochronous header quadlet plus the timestamp (stored in the
>> + * lower 16-bits of the second quadlet).
>> + *
>>   * If a context was successfully created, the kernel writes back a handle to the
>>   * context, which must be passed in for subsequent operations on that context.
>>   */
>> @@ -392,11 +400,51 @@ struct fw_cdev_create_iso_context {
>>   * @header:	Header and payload
>>   *
>>   * &struct fw_cdev_iso_packet is used to describe isochronous packet queues.
>> + * It describes the layout of exactly one isochronous packet to be sent or
>> + * received.
>>   *
>>   * Use the FW_CDEV_ISO_ macros to fill in @control.  The sy and tag fields are
>>   * specified by IEEE 1394a and IEC 61883.
>>   *
>> - * FIXME - finish this documentation
>> + * For receiving packets:
>> + *
>> + * FW_CDEV_ISO_HEADER_LENGTH() determines the number of bytes stripped from
>> + * each packet and returned in struct fw_cdev_event_iso_interrupt instead of
>> + * the payload buffer.  It must be a multiple of 4, and at least as large as
>> + * header_size specified when the context was created.  For example, if
>> + * header length is 12 and header_size is 4, the first 8 bytes are stripped
>> + * from this packet's payload and are returned in struct
>> + * fw_cdev_event_iso_interrupt immediately following the 4-byte isochronous
>> + * header.
>> + *
>> + * If FW_CDEV_ISO_INTERRUPT is specified, an interrupt is generated when this
>> + * packet is received.
>> + *
>> + * If FW_CDEV_ISO_SYNC is specified, this packet descriptor will wait for
>> + * a packet with sync field matching that specified by FW_CDEV_IOC_START_ISO.
>> + *
>> + * FW_CDEV_ISO_PAYLOAD_LENGTH() specifies the number of bytes of the packet's
>> + * payload that should be stored in the data buffer after first removing any
>> + * payload bytes stripped with the headers.  If the packet is larger than
>> + * this specified length, extra bytes are discarded.  If shorter, the
>> + * remaining bytes are padded with undefined contents.
>> + *
>> + * For transmitting packets:
>> + *
>> + * FW_CDEV_ISO_HEADER_LENGTH() determines the number of bytes of payload
>> + * for this packet that are taken from the "header" field of this structure.
>> + *
>> + * If FW_CDEV_ISO_INTERRUPT is specified, an interrupt is generated after
>> + * this packet is sent.
>> + *
>> + * If FW_CDEV_ISO_SKIP is specified, this cycle is skipped.
>> + *
>> + * FW_CDEV_ISO_TAG() and FW_CDEV_ISO_SY() supply the contents of the tag
>> + * and sy fields of the transmitted packet header.
>> + *
>> + * FW_CDEV_ISO_PAYLOAD_LENGTH() determines the number of bytes taken from
>> + * the data buffer for the packet payload.  These bytes, if any, immediately
>> + * follow any bytes taken from the "header" field.
>>   */
>>  struct fw_cdev_iso_packet {
>>  	__u32 control;
>> @@ -412,10 +460,21 @@ struct fw_cdev_iso_packet {
>>   *
>>   * Queue a number of isochronous packets for reception or transmission.
>>   * This ioctl takes a pointer to an array of &fw_cdev_iso_packet structs,
>> - * which describe how to transmit from or receive into a contiguous region
>> - * of a mmap()'ed payload buffer.  As part of the packet descriptors,
>> - * a series of headers can be supplied, which will be prepended to the
>> - * payload during DMA.
>> + * each which specifies how to transmit or receive a single isochronous
>> + * packet.  This array of packets is transmitted in the order provided,
>> + * or filled in the order that packets are received.
>> + *
>> + * For receiving, each packet can be split into a "header" portion and
>> + * a "data" portion.  The header portion is returned in struct
>> + * fw_cdev_event_iso_interrupt, and can include the isochronous packet
>> + * headers in addition to a portion of the packet payload.  The "data"
>> + * portion is DMAed directly into a buffer specified by the "data" field
>> + * and consists of the packet payload that follows the "header" portion.
>> + *
>> + * For transmitting, each packet can be split into a "header" portion and
>> + * a "data" portion.  The header portion is taken from the "header" field
>> + * of struct fw_cdev_iso_packet for that packet.  The data portion is DMAed
>> + * directly out of the memory pointed to by the "data" field.
>>   *
>>   * The kernel may or may not queue all packets, but will write back updated
>>   * values of the @packets, @data and @size fields, so the ioctl can be
> 
> 




