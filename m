Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <20050707005842.GF28181@phunnypharm.org>
References: <b67e5e64ce71dd93433ff9688f384ce4@pocketinet.com> <20050707005842.GF28181@phunnypharm.org>
Message-Id: <42ee9fc83c4f60a3754dcb6970410f4e@pocketinet.com>
From: Travis Griggs <tgriggs@pocketinet.com>
Subject: Re: [PATCH] output number of send/recv contexts
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  7 00:04:29 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Jul 6, 2005, at 17:58, Ben Collins wrote:

> On Wed, Jul 06, 2005 at 05:38:05PM -0700, Travis Griggs wrote:
>> It would be really nice if the DEBUGMSG which indicates how many
>> recieve/xmit contexts are available were not a DEBUGMSG, but standard.
>> Patch below to change it.
>
> How about putting this in one line of output. Don't want to clutter 
> dmesg
> any more than we have to.
>
>> I just used svn diff's output, is there a different way I need to
>> create it?
>
> SVN diff is the prefered method for us, thanks.

OK, a single line version. Thanks for the hints and consideration of 
this.

--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


Index: ohci1394.c
===================================================================
--- ohci1394.c	(revision 1294)
+++ ohci1394.c	(working copy)
@@ -3369,13 +3369,12 @@
  	/* Determine the number of available IR and IT contexts. */
  	ohci->nb_iso_rcv_ctx =
  		get_nb_iso_ctx(ohci, OHCI1394_IsoRecvIntMaskSet);
-	DBGMSG("%d iso receive contexts available",
-	       ohci->nb_iso_rcv_ctx);
-
  	ohci->nb_iso_xmit_ctx =
  		get_nb_iso_ctx(ohci, OHCI1394_IsoXmitIntMaskSet);
-	DBGMSG("%d iso transmit contexts available",
-	       ohci->nb_iso_xmit_ctx);
+	PRINT(KERN_INFO,
+		"Available isochronous contexts: receive=%d transmit=%d",
+		ohci->nb_iso_rcv_ctx,
+		ohci->nb_iso_xmit_ctx);

  	/* Set the usage bits for non-existent contexts so they can't
  	 * be allocated */




