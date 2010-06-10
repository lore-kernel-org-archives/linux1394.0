Message-ID: <4C112BBB.8060202@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 20:15:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/16] firewire: add CSR NODE_IDS support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-6-git-send-email-clemens@ladisch.de>
	<4C111442.7070803@s5r6.in-berlin.de>
In-Reply-To: <4C111442.7070803@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Or we could do
> 
> 	case CSR_NODE_IDS: /* per 1394.1 clause 3.2.8 */
[...]
> and the fw-ohci part of the patch goes away.
> 
> But the solution that I prefer is:
> 
> Leave NODE_IDS unimplemented as long as IEEE 1394 and 1394.1 are not
> revised to remove their conflict and as long as there is no revision of
> one or both specs that make NODE_IDS do anything *useful*.

Hmm, 08/16 firewire: add CSR CYCLE_TIME write support uses the fw-ohci
part of 05/16.  Maybe I take 05/16.  Or I rebase 08/16.  Or something.

>> --- a/drivers/firewire/core-transaction.c
>> +++ b/drivers/firewire/core-transaction.c
>> @@ -1023,6 +1023,17 @@ static void handle_registers(struct fw_card *card, struct fw_request *request,
>>  		}
>>  		break;
>>  
>> +	case CSR_NODE_IDS:
>> +		if (tcode == TCODE_READ_QUADLET_REQUEST)
>> +			*data = cpu_to_be32(card->driver->
>> +					read_csr_reg(card, CSR_NODE_IDS));
>> +		else if (tcode == TCODE_WRITE_QUADLET_REQUEST)
>> +			card->driver->write_csr_reg(card, CSR_NODE_IDS,
>> +						    be32_to_cpu(*data));

I do wonder though whether the write branch isn't actually wrong.

Per OHCI, NodeID.busNumber is used in the AT contexts as upper part of
the source node ID of outbound requests and outbound responses if a
certain flag is set in the AT data.  And clause 12.3 says, the source
bus ID of physical responses shall be either the local bus ID or
NodeID.busNumber --- but doesn't tell us under which condition one or
the other is going to be used. #-|

Per IEEE 1394.1 clause 4.1 and 7.1 ff, the source bus ID of a request or
response shall be 3ff (local bus) when sent by a requester or responder.

So, AFAIU NodeID.busNumber must be left at 3ff at all times.

Plus, if a malicious remote node writes to our NODE_IDS after your patch
*and* the link layer controller decides to use your NodeID.busNumber in
physical responses, the responses with a then wrong source bus ID will
land nowhere, neither on the local bus nor on a remote bus.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



