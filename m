From: Jim Radford <radford@indigita.com>
Subject: [PATCH] libraw1394 backwards compatibile iso ABI
Message-ID: <20031208212442.GA29088@indigita.com>
References: <1070553608.2637.139.camel@kino.dennedy.org> <25132.1070607566@www13.gmx.net> <20031206002248.GA13110@indigita.com>
Mime-Version: 1.0
In-Reply-To: <20031206002248.GA13110@indigita.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  8 12:25:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Fri, Dec 05, 2003 at 04:22:48PM -0800, Jim Radford wrote:
> Here is a patch that implements the backwards compatibile ABI.
> I'll submit the analogus patch for libraw1394 when its svn repo
> comes back to life.  Ben?

Here is the libraw1394 half of the patch.

-Jim

Index: raw1394.h
===================================================================
--- raw1394.h	(revision 138)
+++ raw1394.h	(working copy)
@@ -57,7 +57,7 @@
 
 /* The dma mode when receiving iso data. Must be supported by chipset */
 enum raw1394_iso_dma_recv_mode {
-	RAW1394_DMA_DEFAULT = 0,           /* use the default mode, this is BUFFERFILL for ohci */
+	RAW1394_DMA_DEFAULT = -1,           /* use the default mode, this is BUFFERFILL for ohci */
 	RAW1394_DMA_BUFFERFILL = 1,        /* BUFFER_FILL mode */
 	RAW1394_DMA_PACKET_PER_BUFFER = 2  /* PACKET_PER_BUFFER mode */
 };



