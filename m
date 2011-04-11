Date: Mon, 11 Apr 2011 15:23:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3] firewire: sbp2: use target-specific CDB size
Message-ID: <20110411152335.54a76e52@stein>
In-Reply-To: <4DA2B406.4080305@ladisch.de>
References: <4DA2B3DC.7010104@ladisch.de>
	<4DA2B406.4080305@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 11 Clemens Ladisch wrote:
> The SBP-2 driver would support a CDB size of 16, but this cannot be
> blindly declared as the actual supported CDB size because many targets
> have a lower limit.
> 
> Instead, read the actual maximum CDB size from the unit directory.
[...]
> @@ -1057,6 +1059,10 @@ static int sbp2_scan_unit_dir(struct sbp
>  		case SBP2_CSR_UNIT_CHARACTERISTICS:
>  			/* the timeout value is stored in 500ms units */
>  			tgt->mgt_orb_timeout = (value >> 8 & 0xff) * 500;
> +			/* the ORB size is stored in quadlets */
> +			orb_size = max((value & 0xff) * 4, 20 + 12);
> +			shost->max_cmd_len = min(orb_size - 20,
> +						 SBP2_MAX_CDB_SIZE);
>  			break;
>  
>  		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
[...]

I disagree.  SBP-2 5.1.2 correctly states that ORB sizes ( = 20 bytes
plus CDB sizes) are defined by the CDB sizes of the command set that a
target implements.  The clause goes on to incorrectly state that a "target
reports this size in its configuration ROM (see 7.4.8)".

Clause 7.4.8 Unit_Characteristics is explicitly about _minimum_ ORB sizes
(SBP-2 command ORB headers + CDB + padding) due to the sizes of block
requests that a target might want to issue to fetch an ORB. --- There is
a bug in fw-sbp2 and the older sbp2 in the regard that we do not yet
ensure that indeed at least as much memory is DMA accessible.

As far as I can tell, a target may issue arbitrary many small or large
read requests to fetch a single ORB, limited only by the initiator's
Configuration_ROM.Bus_Info_Block.max_rec.

fw-sbp2's shost->max_cmd_len truly is only a limit of the initiator port
implementation, not a target port/ logical unit limitation.  The target's
logical unit's limitations are figured out by Linux SCSI core and command
set drivers without involvement of the transport layer.
-- 
Stefan Richter
-=====-==-== -=-- -=-==
http://arcgraph.de/sr/



