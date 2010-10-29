Message-ID: <4CCA7F19.2050509@ladisch.de>
Date: Fri, 29 Oct 2010 10:00:25 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: RFC: (not) cancelling packets (was: [PATCH 0/4] AR fixes)
References: <4CC55099.1060602@ladisch.de>
In-Reply-To: <4CC55099.1060602@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> there seems to be a problem with the contents of packets that are sent
> out while being cancelled.

The problem is that ohci_cancel_packet yanks out the payload DMA mapping
although the controller might still be using it.  On my AMD64 machine,
the controller gets zeroes when reading from unmapped packets, but I'm
not sure whether it might be possible for architectures with other
IOMMUs to raise a bus error or Machine Check Exception in this
situation.  In any case, sending a wrong payload is a clear bug.

It does not appear to be possible to actually cancel packets from a
running DMA program.  While the OHCI spec does not forbid modifying
descriptors in AT context programs, it would not be possible to detect
if the controller has seen any changes (a descriptor block that has been
taken out of the linked list and therefore ignored by the controller
looks the same as a descriptor block that was prefetched and has not yet
been completed; and nothing can be concluded from the status of the
following descriptors because of AT pipelining).

While it might be possible to add information to struct driver_data so
that the payload can always be unmapped in at_handle_packet, we would
still have to ensure that memory does not get freed or overwritten.
So we always have to keep the fw_packet around until the controller has
handled its DMA descriptor; in other words, cancel_packet should be
changed to wait_for_packet_completion or something like that.

There are currently four situations where we try to cancel packets:

1) In fw_core_handle_response, we cancel the request packet because the
   AT request tasklet might not yet have been handled it.  However, we
   know that the controller has completed the request, so unmapping the
   payload is safe.

2) In split_transaction_timeout_callback, we cancel the request packet,
   just to be sure.  At the moment, fw_send_request starts the timer
   when the packet is queued, so it's possible that the data has not yet
   been sent when the timer fires.  If we'd start the timer at the
   correct time (when the packet has been sent, using the returned
   timestamp as base for the timeout), we wouldn't need to cancel the
   request.

3) In fw_device_op_release.  Here we could just wait.

4) In sbp2_cancel_orbs, which is called from sbp2_send_management_orb,
   sbp2_login, sbp2_reconnect, and sbp2_scsi_abort.  Waiting for the
   request packet to complete should be possible, except perhaps for the
   last one, but I don't know too much about SBP or the SCSI API.

AFAICS there will never be too many packets for which we will need to
wait because tlabels are allocated globally.


Regards,
Clemens



