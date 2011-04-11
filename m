Date: Mon, 11 Apr 2011 14:26:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3] firewire: ohci: avoid separate DMA mapping for
	small AT payloads
Message-ID: <20110411142651.638311e0@stein>
In-Reply-To: <4DA2B482.4060701@ladisch.de>
References: <4DA2B3DC.7010104@ladisch.de>
	<4DA2B482.4060701@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 11 Clemens Ladisch wrote:
> For AT packet payloads of up to eight bytes, we have enough unused space
> in the DMA descriptors list so that we can put a copy of the payload
> there and thus avoid having to create a separate streaming DMA mapping
> for the payload buffer.
> 
> In a CPU-bound microbenchmark that just sends 8-byte packets, bandwidth
> was measured to increase by 5.7 %, from 1009 KB/s to 1067 KB/s.  In
> practice, the only performance-sensitive usage of small asynchronous
> packets is the SBP-2 driver's write to the ORB_POINTER register during
> SCSI command submission.

Thanks for the patch and the test data.  (I haven't looked at it in detail
yet.)

There is an additional benefit concerning code simplicity:  All drivers
which issue 8-byte payload requests (fw-sbp2 with its ORB_POINTER block
writes; fw-core, firedtv, snd-firewire-lib with lock requests) now do not
have to allocate streaming DMA capable memory anymore but can freely work
with on-stack allocations, heap-allocated structs without cache line
alignments, etc.
-- 
Stefan Richter
-=====-==-== -=-- -=-==
http://arcgraph.de/sr/



