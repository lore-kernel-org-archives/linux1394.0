Date: Thu, 30 Jan 2014 14:01:06 +0300
From: Dan Carpenter <dan.carpenter@oracle.com>
Subject: re: firewire: net: use dev_printk API
Message-ID: <20140130110106.GA29683@elgon.mountain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

Hello Stefan Richter,

The patch 8408dc1c14c1: "firewire: net: use dev_printk API" from Feb
19, 2012, leads to the following static checker warning:

	drivers/firewire/net.c:935 fwnet_write_complete()
	warn: 'ptask' was already freed."

drivers/firewire/net.c
   922  static void fwnet_write_complete(struct fw_card *card, int rcode,
   923                                   void *payload, size_t length, void *data)
   924  {
   925          struct fwnet_packet_task *ptask = data;
   926          static unsigned long j;
   927          static int last_rcode, errors_skipped;
   928  
   929          if (rcode == RCODE_COMPLETE) {
   930                  fwnet_transmit_packet_done(ptask);
   931          } else {
   932                  fwnet_transmit_packet_failed(ptask);
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Might free "ptask".

   933  
   934                  if (printk_timed_ratelimit(&j,  1000) || rcode != last_rcode) {
   935                          dev_err(&ptask->dev->netdev->dev,
                                        ^^^^^^^^^^^^^^^^^^^^^^^^
Use after free.

   936                                  "fwnet_write_complete failed: %x (skipped %d)\n",
   937                                  rcode, errors_skipped);
   938  
   939                          errors_skipped = 0;
   940                          last_rcode = rcode;
   941                  } else
   942                          errors_skipped++;
   943          }
   944  }

regards,
dan carpenter




