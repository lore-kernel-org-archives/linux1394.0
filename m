Message-ID: <4D675EC6.7060300@ladisch.de>
Date: Fri, 25 Feb 2011 08:48:22 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [FFADO-user] DICE and FFADO with Juju
References: <4D5AA7CC.6000706@weiss.ch>	<20110215210246.10d46811@stein>	<4D5EA630.109@weiss.ch>	<20110221154817.5bb384c1@stein>	<4D660F54.400@ladisch.de>
	<4D6679A8.10200@ladisch.de>
In-Reply-To: <4D6679A8.10200@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: ffado-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, ffado-user@lists.sourceforge.net, Rolf Anderegg <rolf.anderegg@weiss.ch>

I wrote:
> I wrote:
> > I have a suspicion that FFADO does not always queue enough packets,
> 
> ... but this suspicion doesn't seem to be justified; I got confused
> by libraw1394's internals.
> 
> But now I'm quite sure that libraw1394 does something wrong when
> calculating cycle numbers ...

As it turns out, my first suspicion was more correct, but the actual
culprit is libraw1394:

--8<---------------------------------------------------------------->8--
[PATCH libraw1394] do not delay iso packet queueing

Libraw1394's attempt to optimize away the packet queueing ioctl syscall
overhead was a little bit too successful: when used with FFADO's
streaming system, it ended up delaying packets after their intended
transmission time.

For now, to ensure correctness, don't try to optimize anything.

This makes FFADO playback on Juju with my DICE work.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 src/fw-iso.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

--- libraw1394-2.0.6/src/fw-iso.c
+++ libraw1394-2.0.6/src/fw-iso.c
@@ -79,10 +79,8 @@ queue_packet(fw_handle_t handle,
 	if (handle->iso.head + handle->iso.max_packet_size > handle->iso.buffer_end)
 		handle->iso.head = handle->iso.buffer;
 
-	/* Queue the packets in the kernel if we filled up the packets
-	 * array or wrapped the payload buffer. */
-	if (handle->iso.packet_index == handle->iso.irq_interval ||
-	    handle->iso.head == handle->iso.buffer) {
+	/* queue each packet individually */
+	if (1) {
 		queue_iso.packets = ptr_to_u64(handle->iso.packets);
 		queue_iso.size    = handle->iso.packet_index * sizeof handle->iso.packets[0];
 		queue_iso.data    = ptr_to_u64(handle->iso.first_payload);



