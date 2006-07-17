From: Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>
Message-Id: <200607171830.UAA19507@faui40p.informatik.uni-erlangen.de>
Subject: sbp2util_node_write_no_wait failed & ext3 with prop. fix
Date: Mon, 17 Jul 2006 20:30:28 +0200 (MEST)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


System:
  Apple G4 Cube (single CPU ppc32), linux-2.6.16-gentoo-r9, pmac32_defconfig,
  (latest kernel available from gentoo). External firewire RAID system
  (areca.com.tw ARC-5010 IDE, Oxford 922 IDE/Firewire-800 converter). Latest
  firmware on RAID and firewire converters. Ext3 filesystem for data on
  Raid (no system dirs like / or /usr).

Problem:
  Copying files onto the Raid filesystem works for eg: 10 seconds. afterwards
  it stops (no activity lights on raid), then the following error message
  shows up. Then 20..30 seconds pause, then activity continues for another
  10 seconds, then cycle repeats. Aka: 20 out of 30 seconds the system is
  waiting for aborts:

   sbp2util_node_write_no_wait failed.

   ieee1394: sbp2: aborting sbp2 command
   sd 13:0:0:0:
   Write (10): 2a 00 27 c8 91 b1 00 00 80 00

Debugging:
  - Googling the problem does not reveal solutions except for the
    ususal "upgrade all firmware" or "throw away the hardware and buy a simple
    standard PC".

  - Problem only happens with ext3 filesystem - not with ext2 filesystem.
    With ext2 filesystem, writing files to raid works fine.

  - If sbp2 option serialize_io is set to 0, then the behavior stays the
    same, but above error is shown multiple times.
  - This is with CONFIG_PREEMT_NONE. Have not tried other preemption models
    (system is supposed to become a server anyhow).

  - Adding debug output to iee1394 modules reveals that
    drivers/ieee1394/ieee1394_transactions.c:hpsb_get_tlabel()
    fails in down_trylock(&tp->count), which results in 
    sbp2util_node_write_no_wait() to fail.
  
  - Checking the behavior of the 'count' semaphore for the transaction
    labels, it does fluctuate between 63 and going down to maybe 60
    when using ext2 filesystem, but when using ext3 filesystem, it
    stays in the same range for a while (< 10 sec), and then quickly
    goes down to 0 through a range of sbp2util_node_write_no_wait() calls
    that are all in the condition irqs_disabled() == 1.

  - Candidate reason (guessing here): The ext3 filesystem must be doing
    something (related to the journal ?) which will call 
    sbp2util_node_write_no_wait() many times with irqs disabled.
    Because of irqs disabled, hpsb_get_tlabel() will not wait for a label
    (down()), but instead run out of them.
  
  - More debugging reveals that
    drivers/ieee1394/ieee1394_core.c:queue_packet_complete() is still
    called after every sbp2util_node_write_no_wait() (not sure what's
    the call order), BUT hpsbpkt_thread() is never called in before the
    actual error message. Looks as if the ext3 activity happens
    somehow without any possible kernel thread switch in beteween these calls.

Candidate analysis (guessing here, only looked at this stuff for two days):
  - To avoid the problem of starvation ot transaction labels, 
    these transaction labels need to be recycled. This happens in
    the current code via queue_packet_complete(), which enqueues
    the packet for the hpsbpkt_thread(), and that kernel thread will
    then run the packet completion routine (part of the packet header),
    which will the return the transaction label used by the packet.
  
  - The reason why queue_packet_complete() does not seem to call the
    packet completion routine itself but instead let hpsbpkt_thread()
    do this is because in some instances queue_packet_complete() may
    be called from a context where waiting or context switching is
    not appropriate and some completion routines like complete_packet()
    will cause such a context switch - via the "complete()" routine,
    probably to the initiating process.
  
  - For packets generated via sbp2util_node_write_no_wait() on the
    other hand, the packet completion routine is sbp2_free_packet,
    which simply frees the tlabel and packet structures, but does not
    cause any context switch. Thus it does seem unnecessary to
    require scheduling of hpsbpkt_thread() to reclaim the tlabels for
    those packets. Instead, for those packets, queue_packet_complete()
    could call the completion routine directly.

Proposed solution:
 -  Appended diff:
    - Add a new argument "waiter" (boolean) to 
      hpsb_set_packet_complete_task(...,waiter). Set to 1, the caller
      indicates that the completion routine needs to be called
      via hpsbpkt_thread() (default). Set to 0, the caller indicates
      that the completion routine can be executed directly by
      queue_packet_complete(), aka: that calling the completion routine
      is interrupt safe.
    - Modified all calls to hpsb_set_packet_complete_task() to use
      waiter = 1, except sbp2util_node_write_no_wait(). That routine
      will use 0, if the new module parameter "reclaim_tlabels" is set
      to 1 (default to 0). Aka: changes introduce NO differences in
      the code EXCEPT for packets generated by 
      sbp2/sbp2util_node_write_no_wait() IF the user loads it with this
      new parameter set. Like: this patch should be very safe to add.
    - Provided debugging output to suggest to the user to set this
      parameter when the initial error ("sbp2util_node_write_no_wait failed")
      is encountered.
 - Results: Works as expected, no more errors, no more timeout with ext3.

Summary:
 - Please tell me what else i should do to get some form of fix (the one
   o proposed or a different one) for this problen into the linux kernel,
   and/or suggestions of what else i should/could test as workarounds.
 - I have not tried to extend the analysis into ext3, mainly because
   that seemed complex, and even though it looks bogus to me that
   ext causes this continuous calls to sbp2util_node_write_no_wait()
   without context switches happening, it looks even more bogus to
   not imediately recplain simple data structures like tlabels - especially
   if the behavior after failures is 20 seconds timeout.
      
Cheers
    Toerless
    (tte@cs.fau.de)

diff -cr /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/eth1394.c ./eth1394.c
*** /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/eth1394.c	Mon Jul 17 08:57:00 2006
--- ./eth1394.c	Mon Jul 17 07:57:41 2006
***************
*** 1556,1562 ****
  
  	ptask->packet = packet;
  	hpsb_set_packet_complete_task(ptask->packet, ether1394_complete_cb,
! 				      ptask);
  
  	if (hpsb_send_packet(packet) < 0) {
  		ether1394_free_packet(packet);
--- 1556,1562 ----
  
  	ptask->packet = packet;
  	hpsb_set_packet_complete_task(ptask->packet, ether1394_complete_cb,
! 				      ptask, 1);
  
  	if (hpsb_send_packet(packet) < 0) {
  		ether1394_free_packet(packet);
diff -cr /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/ieee1394_core.c ./ieee1394_core.c
*** /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/ieee1394_core.c	Mon Jul 17 08:57:00 2006
--- ./ieee1394_core.c	Mon Jul 17 09:22:45 2006
***************
*** 103,113 ****
   * @data: data (if any) to pass to the above function
   */
  void hpsb_set_packet_complete_task(struct hpsb_packet *packet,
! 				   void (*routine)(void *), void *data)
  {
  	WARN_ON(packet->complete_routine != NULL);
  	packet->complete_routine = routine;
  	packet->complete_data = data;
  	return;
  }
  
--- 103,114 ----
   * @data: data (if any) to pass to the above function
   */
  void hpsb_set_packet_complete_task(struct hpsb_packet *packet,
! 				   void (*routine)(void *), void *data, unsigned waiter)
  {
  	WARN_ON(packet->complete_routine != NULL);
  	packet->complete_routine = routine;
  	packet->complete_data = data;
+ 	packet->complete_waiter = waiter ? 1 : 0;
  	return;
  }
  
***************
*** 580,586 ****
  	int retval;
  
  	init_completion(&done);
! 	hpsb_set_packet_complete_task(packet, complete_packet, &done);
  	retval = hpsb_send_packet(packet);
  	if (retval == 0)
  		wait_for_completion(&done);
--- 581,587 ----
  	int retval;
  
  	init_completion(&done);
! 	hpsb_set_packet_complete_task(packet, complete_packet, &done, 1);
  	retval = hpsb_send_packet(packet);
  	if (retval == 0)
  		wait_for_completion(&done);
***************
*** 1002,1007 ****
--- 1003,1021 ----
  static struct sk_buff_head hpsbpkt_queue;
  static DECLARE_MUTEX_LOCKED(khpsbpkt_sig);
  
+ static inline void do_complete_routine(struct hpsb_packet *packet)
+ {
+ 	void (*complete_routine)(void*);
+ 	void *complete_data;
+ 
+ 	complete_routine = packet->complete_routine;
+ 	complete_data = packet->complete_data;
+ 
+ 	packet->complete_routine = packet->complete_data = NULL;
+ 	packet->complete_waiter = 0;
+ 
+ 	complete_routine(complete_data);
+ }
  
  static void queue_packet_complete(struct hpsb_packet *packet)
  {
***************
*** 1010,1019 ****
  		return;
  	}
  	if (packet->complete_routine != NULL) {
! 		skb_queue_tail(&hpsbpkt_queue, packet->skb);
  
! 		/* Signal the kernel thread to handle this */
! 		up(&khpsbpkt_sig);
  	}
  	return;
  }
--- 1024,1037 ----
  		return;
  	}
  	if (packet->complete_routine != NULL) {
! 		if (packet->complete_waiter) {
! 			skb_queue_tail(&hpsbpkt_queue, packet->skb);
  
! 			/* Signal the kernel thread to handle this */
! 			up(&khpsbpkt_sig);
! 		} else {
! 			do_complete_routine(packet);
! 		}
  	}
  	return;
  }
***************
*** 1022,1029 ****
  {
  	struct sk_buff *skb;
  	struct hpsb_packet *packet;
- 	void (*complete_routine)(void*);
- 	void *complete_data;
  
  	daemonize("khpsbpkt");
  
--- 1040,1045 ----
***************
*** 1041,1052 ****
  		while ((skb = skb_dequeue(&hpsbpkt_queue)) != NULL) {
  			packet = (struct hpsb_packet *)skb->data;
  
! 			complete_routine = packet->complete_routine;
! 			complete_data = packet->complete_data;
! 
! 			packet->complete_routine = packet->complete_data = NULL;
! 
! 			complete_routine(complete_data);
  		}
  	}
  
--- 1057,1063 ----
  		while ((skb = skb_dequeue(&hpsbpkt_queue)) != NULL) {
  			packet = (struct hpsb_packet *)skb->data;
  
! 			do_complete_routine(packet);
  		}
  	}
  
diff -cr /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/ieee1394_core.h ./ieee1394_core.h
*** /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/ieee1394_core.h	Mon Jul 17 08:57:00 2006
--- ./ieee1394_core.h	Mon Jul 17 07:59:47 2006
***************
*** 69,74 ****
--- 69,75 ----
  	 * packet is completed.  */
  	void (*complete_routine)(void *);
  	void *complete_data;
+ 	unsigned complete_waiter:1;
  
  	/* XXX This is just a hack at the moment */
  	struct sk_buff *skb;
***************
*** 81,87 ****
  
  /* Set a task for when a packet completes */
  void hpsb_set_packet_complete_task(struct hpsb_packet *packet,
! 		void (*routine)(void *), void *data);
  
  static inline struct hpsb_packet *driver_packet(struct list_head *l)
  {
--- 82,88 ----
  
  /* Set a task for when a packet completes */
  void hpsb_set_packet_complete_task(struct hpsb_packet *packet,
! 		void (*routine)(void *), void *data, unsigned waiter);
  
  static inline struct hpsb_packet *driver_packet(struct list_head *l)
  {
diff -cr /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/ieee1394_transactions.c ./ieee1394_transactions.c
*** /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/ieee1394_transactions.c	Mon Jul 17 08:57:00 2006
--- ./ieee1394_transactions.c	Mon Jul 17 09:23:35 2006
***************
*** 140,147 ****
  	tp = &packet->host->tpool[packet->node_id & NODE_MASK];
  
  	if (irqs_disabled() || in_atomic()) {
! 		if (down_trylock(&tp->count))
  			return 1;
  	} else {
  		down(&tp->count);
  	}
--- 140,149 ----
  	tp = &packet->host->tpool[packet->node_id & NODE_MASK];
  
  	if (irqs_disabled() || in_atomic()) {
! 		if (down_trylock(&tp->count)) {
! 			HPSB_ERR("hpsb_get_tlabel: no more ieee1394 transaction labels.");
  			return 1;
+ 		}
  	} else {
  		down(&tp->count);
  	}
diff -cr /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/raw1394.c ./raw1394.c
*** /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/raw1394.c	Mon Jul 17 08:57:00 2006
--- ./raw1394.c	Mon Jul 17 07:58:38 2006
***************
*** 756,762 ****
  	}
  
  	hpsb_set_packet_complete_task(packet,
! 				      (void (*)(void *))queue_complete_cb, req);
  
  	spin_lock_irqsave(&fi->reqlists_lock, flags);
  	list_add_tail(&req->list, &fi->req_pending);
--- 756,763 ----
  	}
  
  	hpsb_set_packet_complete_task(packet,
! 				      (void (*)(void *))queue_complete_cb,
! 				      req, 1);
  
  	spin_lock_irqsave(&fi->reqlists_lock, flags);
  	list_add_tail(&req->list, &fi->req_pending);
***************
*** 800,806 ****
  	req->req.length = 0;
  	hpsb_set_packet_complete_task(packet,
  				      (void (*)(void *))queue_complete_req,
! 				      req);
  
  	spin_lock_irqsave(&fi->reqlists_lock, flags);
  	list_add_tail(&req->list, &fi->req_pending);
--- 801,807 ----
  	req->req.length = 0;
  	hpsb_set_packet_complete_task(packet,
  				      (void (*)(void *))queue_complete_req,
! 				      req, 1);
  
  	spin_lock_irqsave(&fi->reqlists_lock, flags);
  	list_add_tail(&req->list, &fi->req_pending);
***************
*** 864,870 ****
  
  	req->req.length = 0;
  	hpsb_set_packet_complete_task(packet,
! 				      (void (*)(void *))queue_complete_cb, req);
  
  	spin_lock_irqsave(&fi->reqlists_lock, flags);
  	list_add_tail(&req->list, &fi->req_pending);
--- 865,872 ----
  
  	req->req.length = 0;
  	hpsb_set_packet_complete_task(packet,
! 				      (void (*)(void *))queue_complete_cb,
! 				      req, 1);
  
  	spin_lock_irqsave(&fi->reqlists_lock, flags);
  	list_add_tail(&req->list, &fi->req_pending);
***************
*** 1993,1999 ****
  	req->req.length = 0;
  	req->packet = packet;
  	hpsb_set_packet_complete_task(packet,
! 				      (void (*)(void *))queue_complete_cb, req);
  	spin_lock_irqsave(&fi->reqlists_lock, flags);
  	list_add_tail(&req->list, &fi->req_pending);
  	spin_unlock_irqrestore(&fi->reqlists_lock, flags);
--- 1995,2002 ----
  	req->req.length = 0;
  	req->packet = packet;
  	hpsb_set_packet_complete_task(packet,
! 				      (void (*)(void *))queue_complete_cb, 
! 				      req, 1);
  	spin_lock_irqsave(&fi->reqlists_lock, flags);
  	list_add_tail(&req->list, &fi->req_pending);
  	spin_unlock_irqrestore(&fi->reqlists_lock, flags);
diff -cr /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/sbp2.c ./sbp2.c
*** /usr/src/linux-2.6.16-gentoo-r9/drivers/ieee1394/sbp2.c	Mon Jul 17 08:57:00 2006
--- ./sbp2.c	Mon Jul 17 09:36:52 2006
***************
*** 108,113 ****
--- 108,124 ----
  MODULE_PARM_DESC(serialize_io, "Serialize I/O coming from scsi drivers (default = 1, faster = 0)");
  
  /*
+  * Candidate bugfix for ieee1394_transactions.c behavior in conjunction with
+  * ext3 filesystem. Transaction labels can run out easily because
+  * writing of the journal occurs in the kernel such that
+  * hpsbpkt_thread() is never called to reclaim the transaction labels
+  */
+ 
+ static int reclaim_tlabels = 0;
+ module_param(reclaim_tlabels, int, 0444);
+ MODULE_PARM_DESC(reclaim_tlabels, "Reclaim ieee1394 transaction labels immediately");
+ 
+ /*
   * Bump up max_sectors if you'd like to support very large sized
   * transfers. Please note that some older sbp2 bridge chips are broken for
   * transfers greater or equal to 128KB.  Default is a value of 255
***************
*** 383,389 ****
  
  	hpsb_set_packet_complete_task(packet,
  				      (void (*)(void *))sbp2_free_packet,
! 				      packet);
  
  	hpsb_node_fill_packet(ne, packet);
  
--- 394,400 ----
  
  	hpsb_set_packet_complete_task(packet,
  				      (void (*)(void *))sbp2_free_packet,
! 				      packet, reclaim_tlabels ? 0 : 1);
  
  	hpsb_node_fill_packet(ne, packet);
  
***************
*** 1943,1949 ****
  		SBP2_ORB_DEBUG("write command agent, command orb %p", command_orb);
  
  		if (sbp2util_node_write_no_wait(ne, addr, data, 8) < 0) {
! 			SBP2_ERR("sbp2util_node_write_no_wait failed.\n");
  			return -EIO;
  		}
  
--- 1954,1962 ----
  		SBP2_ORB_DEBUG("write command agent, command orb %p", command_orb);
  
  		if (sbp2util_node_write_no_wait(ne, addr, data, 8) < 0) {
! 			SBP2_ERR("sbp2util_node_write_no_wait failed.");
! 			SBP2_INFO("Try to set reclaim_tlabels=1 if this error goes along with");
! 			SBP2_INFO(" 'hpsb_get_tlabel: no more ieee1394 transaction labels.'\n");
  			return -EIO;
  		}
  
***************
*** 1981,1986 ****
--- 1994,2001 ----
  
  		if (sbp2util_node_write_no_wait(ne, addr, &data, 4) < 0) {
  			SBP2_ERR("sbp2util_node_write_no_wait failed");
+ 			SBP2_INFO("Try to set reclaim_tlabels=1 if this error goes along with");
+ 			SBP2_INFO(" 'hpsb_get_tlabel: no more ieee1394 transaction labels.'\n");
  			return -EIO;
  		}
  



