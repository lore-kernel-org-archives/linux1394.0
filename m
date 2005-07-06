Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <b67e5e64ce71dd93433ff9688f384ce4@pocketinet.com>
From: Travis Griggs <tgriggs@pocketinet.com>
Subject: [PATCH] output number of send/recv contexts
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 17:40:00 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

It would be really nice if the DEBUGMSG which indicates how many 
recieve/xmit contexts are available were not a DEBUGMSG, but standard. 
Patch below to change it.

I just used svn diff's output, is there a different way I need to 
create it?

TIA

--
Travis Griggs
Objologist
"There are a thousand hacking at the branches of evil to one who is 
striking at the root"-- Henry David Thoreau


Index: ohci1394.c
===================================================================
--- ohci1394.c	(revision 1294)
+++ ohci1394.c	(working copy)
@@ -3369,12 +3369,12 @@
  	/* Determine the number of available IR and IT contexts. */
  	ohci->nb_iso_rcv_ctx =
  		get_nb_iso_ctx(ohci, OHCI1394_IsoRecvIntMaskSet);
-	DBGMSG("%d iso receive contexts available",
+	PRINT(KERN_INFO, "%d iso receive contexts available",
  	       ohci->nb_iso_rcv_ctx);

  	ohci->nb_iso_xmit_ctx =
  		get_nb_iso_ctx(ohci, OHCI1394_IsoXmitIntMaskSet);
-	DBGMSG("%d iso transmit contexts available",
+	PRINT(KERN_INFO, "%d iso transmit contexts available",
  	       ohci->nb_iso_xmit_ctx);

  	/* Set the usage bits for non-existent contexts so they can't




