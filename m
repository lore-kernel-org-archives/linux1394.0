Subject: Re: RFC: raw1394 change
References: <20021013154126.GD567@phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021013154126.GD567@phunnypharm.org>
Message-ID: <m3k7kmnndm.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 13 12:36:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: aeb@linux1394.org, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> writes:

> Andreas, can you make sure that this patch is not insane or that I am
> missing something obvious?
> 
> queue_complete_cb() always takes the request as it's argument, so it
> seems only safe to initialize the tq using that, rather than delay it.
> 
> I'm getting ready to replace the use of tqueue/workqueue for our package
> complete queue (because I currently have it broken, I'll explain that
> later), and this change will make it a bit easier to do cleanly.

About all this workqueue stuff: I think we should remove the callback
queue entirely from hpsb_packet and just have a function pointer and a
callback data field instead.  When the packet completes or fails we
just call the function:

        struct hpsb_packet {
                ...
                void (*complete)(void *data);
                void *callback_data;
        }

and

        void handle_packet_response(struct hpsb_host *host, int tcode,
                                    quadlet_t *data, size_t size)
        {
                ...
                packet->complete(packet->callback_data);
        }

Only sbp2 and raw1394 use the callback.  There never is more than one
callback queued and I cant see we will ever need that option.  So
instead of adding more compatibility code, we use the simplest
solution.  I realize this suggestion comes a bit late now that you've
coded it all up...


Furthermore, with the above change, we could kill the state_changed
semaphore in hpsb_packet and rewrite the blocking transaction
primitives like this:

 int hpsb_read(struct hpsb_host *host, nodeid_t node, unsigned int generation,
              u64 addr, quadlet_t *buffer, size_t length)
 {
+       DECLARE_COMPLETION(work)
         struct hpsb_packet *packet;
         int retval = 0;

@@ -457,13 +458,14 @@
         }

        packet->generation = generation;
+       packet->callback = complete;
+       packet->callback_data = &work;
         if (!hpsb_send_packet(packet)) {
                retval = -EINVAL;
                goto hpsb_read_fail;
        }

-        down(&packet->state_change);
-        down(&packet->state_change);
+       wait_for_completion(&work);
         retval = hpsb_packet_success(packet);

         if (retval == 0) {

but that's another story...

Kristian




