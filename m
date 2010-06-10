Message-ID: <4C115856.8030405@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 23:25:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 03/16] firewire: core: add CSR STATE_CLEAR/STATE_SET
	support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-4-git-send-email-clemens@ladisch.de>
	<4C10FC6F.6020508@s5r6.in-berlin.de>
In-Reply-To: <4C10FC6F.6020508@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> +static u32 read_state_register(struct fw_card *card)
>> +{
>> +	/*
>> +	 * Fixed bits (IEEE 1394-2008 8.3.2.2.1):
>> +	 * Bits 0-1 (state) always read 00=running.
>> +	 * Bits 2,3 (off, atn) are not implemented as per the spec.
>> +	 * Bit 4 (elog) is not implemented because there is no error log.
>> +	 * Bit 6 (dreq) cannot be set.  It is intended to "disable requests
>> +	 *      from unreliable nodes"; however, IEEE 1212 states that devices
>> +	 *      may "clear their own dreq bit when it has been improperly set".
>> +	 *      Our implementation might be seen as an improperly extensive
>> +	 *      interpretation of "improperly", but the 1212-2001 revision
>> +	 *      dropped this bit altogether, so we're in the clear.  :o)
> 
> 1212-2001 is what really counts; -1994 is largely irrelevant (and a fine
> example of a spec with the occasional useless bit in it).
> 
>> +	 * Bit 7 (lost) always reads 0 because a power reset has never occurred
>> +	 *      during normal operation.
>> +	 * Bit 9 (linkoff) is not implemented because the PC is not powered
>> +	 *      from the FireWire cable.
>> +	 * Bit 15 (gone) always reads 0.  It must be set at a power/command/bus
>> +	 *      reset, but then cleared when the units are ready again, which
>> +	 *      happens immediately for us.
>> +	 */
>> +	return 0;
>> +}

Oh, IEEE 1212-2001 actually redefined STATE_CLEAR/SET as entirely
bus-dependent.  IEEE 1394-2008 still refers to IEEE 1212-1994 alias
ISO/IEC 13213-1994 though.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



