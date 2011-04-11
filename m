Date: Mon, 11 Apr 2011 22:02:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3] firewire: sbp2: use target-specific CDB size
Message-ID: <20110411220237.44d0b0a2@stein>
In-Reply-To: <4DA3215A.6040101@ladisch.de>
References: <4DA2B3DC.7010104@ladisch.de> <4DA2B406.4080305@ladisch.de>
	<20110411152335.54a76e52@stein> <4DA3215A.6040101@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 11 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > On Apr 11 Clemens Ladisch wrote:
> >> The SBP-2 driver would support a CDB size of 16, but this cannot be
> >> blindly declared as the actual supported CDB size because many targets
> >> have a lower limit.
[...]
> > Clause 7.4.8 Unit_Characteristics is explicitly about _minimum_ ORB sizes
> > (SBP-2 command ORB headers + CDB + padding) due to the sizes of block
> > requests that a target might want to issue to fetch an ORB.
> 
> It says at least this much memory must be allocated, but this does not
> necessarily imply that the ORB itself uses all this memory.

Yes, that's what I actually meant to write; not ORB size but size of ORB
+ padding to satisfy read requests that are larger than the ORB.

> > As far as I can tell, a target may issue arbitrary many small or large
> > read requests to fetch a single ORB, limited only by the initiator's
> > Configuration_ROM.Bus_Info_Block.max_rec.
> 
> As far as I can see, restricting the target to one read request per ORB
> is the only interpretation that resolves the apparent conflict between
> 5.1.2 and 7.4.8.
> 
> Furthermore, the state machine description in 9.1.4 explicitly states
> that the fetch agent uses exactly one block read request to read the
> entire ORB.

There are no terms like "shall" or "single"/ "one" in 9.1.4 transition
F1:F2 or state F2.  (At least not in the last working draft = rev 4 of May
14 1998 does not.)  It at most /implies/ that the very first read request
to an ORB is a block read that is large enough to fetch the ORB in a single
go.

I agree that 5.1.2 only really makes sense if Unit_Characteristics.max_ORB
is >= what the command set which is supported by the target requires.
( >= DIV_ROUND_UP(largest CDB size + 20, 4), that is.)

9.1.4 transitions F2:F3 and F4:F2 on the other hand explicitly mention the
optional use of 8 byte read requests whenever only next_ORB is of interest
to the target.

There is no requirement for atomic ORB reads.  Suitably big reads are at
most a performance consideration.

> > As far as I can tell, a target may issue arbitrary many small or large
> > read requests to fetch a single ORB, limited only by the initiator's
> > Configuration_ROM.Bus_Info_Block.max_rec.

(Addition:  SBP-2 annex A demands that an initiator's block read response
capability shall be the maximum of 32 bytes and of the target's
ORB_size * 4 bytes.)

Anyhow.  Even if your understanding of the spec is what the spec writers
really meant,
  1. it does not guarantee that we will get sufficiently large ORB_size
     values in real-world Configuration ROMs (instead, the sensible
     assumption is that devices with garbage in the ROM exist),
  2. shost->max_cmd_len is just an initiator port limit.  Command set
     specific target port/ LU limits are dealt with at higher levels,
     i.e. by SCSI core and SCSI command set drivers, starting with
     evaluation of the INQUIRY response.

> >> The SBP-2 driver would support a CDB size of 16, but this cannot be
> >> blindly declared as the actual supported CDB size because many targets
> >> have a lower limit.

Yes it can be blindly declared.  What is safe to submit to the device is
figured out elsewhere by other means.  For example, READ CAPACITY(16) and
friends are not issued unless the READ CAPACITY response contains ~0 as
returned LBA.
-- 
Stefan Richter
-=====-==-== -=-- -=-==
http://arcgraph.de/sr/



