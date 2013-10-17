MIME-Version: 1.0
Date: Thu, 17 Oct 2013 10:24:08 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: bus resets and split transactions
Message-ID: <03f6d199637bb50cac0287f759b877e1@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

Hi all,

I think I tracked down a problem if bus resets (or selfID completes) 
occur during a split transaction.

I had the problem that during a reboot of several firewire devices one 
device complaint that it could not reallocate the isochronous channel it 
had reallocated previously. Using the FireSpy device to investigate what 
really happened on the bus, I could see that the reallocation took place 
2 seconds after the bus reset.

This should just not happen. Reallocation should take place more or less 
immediately after a bus reset, and that' how it is implemented in our 
own driver. The initial allocation takes place 1 second after bus reset 
(the recommended value specified in IEEE1394), this timer is restarted 
with every new bus reset.

The ischronuous resource allocation is carried out using 
fw_iso_resource_manage().

Further instrumentation of the firewire driver showed that the 
reallocation was started immediately after a bus reset. Because it is a 
split transaction, we see an ACK_PENDING.
Then the bus reset occurs.

Right now the split transaction is canceled after 
card->split_timeout_jiffies (see fw_card_initialize ), which is 
initialized to 2 seconds, which violates IEEE1394 (100 ms). Reducing 
this timeout resolved our problem. Nevertheless, git blame shows that 
this split timeout was chosen by intention.

Then I looked into ohci.c what happens in case of a selfID complete. 
at_context_flush() is called which causes the handle_at_packet tasklet 
run.

I think that in case of an ACK_PENDING event and if context->flushing is 
set, packet->ack should be set to RCODE_GENERATION. This leads also to 
cancelling a split transaction.

case ACK_PENDING + 0x10:
     if (context->flushing) {
         packet->ack = RCODE_GENERATION;
         break;
     } else {
         packet->ack = evt - 0x10;
     }

This change also resolves our problems.

Do you think that's the right way to do? If so I'm happy to send in a 
patch.

Regards,

Stephan



