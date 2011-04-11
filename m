Message-ID: <4DA3215A.6040101@ladisch.de>
Date: Mon, 11 Apr 2011 17:42:18 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] firewire: sbp2: use target-specific CDB size
References: <4DA2B3DC.7010104@ladisch.de>	<4DA2B406.4080305@ladisch.de>
	<20110411152335.54a76e52@stein>
In-Reply-To: <20110411152335.54a76e52@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Apr 11 Clemens Ladisch wrote:
>> The SBP-2 driver would support a CDB size of 16, but this cannot be
>> blindly declared as the actual supported CDB size because many targets
>> have a lower limit.
>> 
>> Instead, read the actual maximum CDB size from the unit directory.
> [...]
>> @@ -1057,6 +1059,10 @@ static int sbp2_scan_unit_dir(struct sbp
>>  		case SBP2_CSR_UNIT_CHARACTERISTICS:
>>  			/* the timeout value is stored in 500ms units */
>>  			tgt->mgt_orb_timeout = (value >> 8 & 0xff) * 500;
>> +			/* the ORB size is stored in quadlets */
>> +			orb_size = max((value & 0xff) * 4, 20 + 12);
>> +			shost->max_cmd_len = min(orb_size - 20,
>> +						 SBP2_MAX_CDB_SIZE);
>>  			break;
>>  
>>  		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
> [...]
> 
> I disagree.  SBP-2 5.1.2 correctly states that ORB sizes ( = 20 bytes
> plus CDB sizes) are defined by the CDB sizes of the command set that a
> target implements.  The clause goes on to incorrectly state that a "target
> reports this size in its configuration ROM (see 7.4.8)".
> 
> Clause 7.4.8 Unit_Characteristics is explicitly about _minimum_ ORB sizes
> (SBP-2 command ORB headers + CDB + padding) due to the sizes of block
> requests that a target might want to issue to fetch an ORB.

It says at least this much memory must be allocated, but this does not
necessarily imply that the ORB itself uses all this memory.

> As far as I can tell, a target may issue arbitrary many small or large
> read requests to fetch a single ORB, limited only by the initiator's
> Configuration_ROM.Bus_Info_Block.max_rec.

As far as I can see, restricting the target to one read request per ORB
is the only interpretation that resolves the apparent conflict between
5.1.2 and 7.4.8.

Furthermore, the state machine description in 9.1.4 explicitly states
that the fetch agent uses exactly one block read request to read the
entire ORB.


Regards,
Clemens



