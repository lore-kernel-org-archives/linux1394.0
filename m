Message-ID: <4247F1E0.8010300@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: ieee1394 svn and 2.6.11.6-RT
Content-Type: multipart/mixed;
 boundary="------------030706020208040203060500"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 28 04:01:31 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------030706020208040203060500
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi all,

I tried compiling the ieee1394 SVN into kernel 2.6.11.6 +  
realtime-preempt-2.6.11-final-V0.7.40-04.
There is one offending bit of code in ieee1394_core.c making this build 
fail.

I traced it down to the fact that the RT patch changes the 
semaphore/mutex behaviour and doesnt allow DECLARE_MUTEX_LOCKED:

<linux/rt_lock.h>:
...
/*
 * DECLARE_MUTEX_LOCKED() is deprecated: very hard to initialize properly
 * and it also often signals abuse of semaphores.
 */
...

so I gave it a try to fix this. I didn't dig into the exact use of this 
mutex very deep, so can someone verify that my patch is correct?
(if not please inform me why)

Greets,

Pieter

--------------030706020208040203060500
Content-Type: text/x-patch;
 name="ieee1394_mutex_init.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="ieee1394_mutex_init.patch"

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1273)
+++ ieee1394_core.c	(working copy)
@@ -1012,9 +1012,8 @@
 static int khpsbpkt_pid = -1, khpsbpkt_kill;
 static DECLARE_COMPLETION(khpsbpkt_complete);
 static struct sk_buff_head hpsbpkt_queue;
-static DECLARE_MUTEX_LOCKED(khpsbpkt_sig);
+static DECLARE_MUTEX(khpsbpkt_sig);
 
-
 static void queue_packet_complete(struct hpsb_packet *packet)
 {
 	if (packet->no_waiter) {
@@ -1039,6 +1038,8 @@
 
 	daemonize("khpsbpkt");
 
+	down(&khpsbpkt_sig); // initialize as locked
+	
 	while (1) {
 		if (down_interruptible(&khpsbpkt_sig)) {
 			if (current->flags & PF_FREEZE) {

--------------030706020208040203060500--



