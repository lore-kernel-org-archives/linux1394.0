From: randy_dunlap <rdunlap@xenotime.net>
Subject: Re: [patch] rawiso buffer leak - take 2
Message-Id: <20050516121633.05aa418a.rdunlap@xenotime.net>
In-Reply-To: <EDA0386667E99A4CAC673109B023D2B65E12F0@exnswn2-syd.nexus.csiro.au>
References: <EDA0386667E99A4CAC673109B023D2B65E12F0@exnswn2-syd.nexus.csiro.au>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 19:06:11 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith.Bengston@csiro.au
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 16 May 2005 10:17:52 +1000 Keith.Bengston@csiro.au wrote:

Please don't use quoted-printable or other encodings, only text/plain.


| diff -Naurp ieee1394vanilla/iso.c ieee1394/iso.c
| --- ieee1394vanilla/iso.c	2004-04-06 02:13:16.000000000 +1000
| +++ ieee1394/iso.c	2005-05-03 14:07:53.000000000 +1000

diff file names should begin at linux/ top-level directory, e.g.,
--- a/drivers/ieee1394vanilla/iso.c	2004-04-06 02:13:16.000000000 +1000
+++ b/drivers/ieee1394/iso.c	2005-05-03 14:07:53.000000000 +1000


| @@ -395,7 +396,7 @@ void hpsb_iso_packet_sent(struct hpsb_is
|  }
|  
|  void hpsb_iso_packet_received(struct hpsb_iso *iso, u32 offset, u16
| len,
^^^^^^^^^^^^ lots of weird line breaks, needs a new email client


| diff -Naurp ieee1394vanilla/iso.h ieee1394/iso.h
| --- ieee1394vanilla/iso.h	2003-12-09 02:22:45.000000000 +1100
| +++ ieee1394/iso.h	2005-05-03 14:07:53.000000000 +1000
| +
| +	/* length in bytes of the packet including header/trailer.
| +         * MUST be at structure end, since the first part of this
| structure is also 
| +         * defined in raw1394.h (i.e. struct raw1394_iso_packet_info),
| is copied to 
| +         * userspace and is accessed there through libraw1394. 
| +         */

Kernel long comment style is:
	/*
	 * comments
	 */

| diff -Naurp ieee1394vanilla/ohci1394.c ieee1394/ohci1394.c
| --- ieee1394vanilla/ohci1394.c	2005-04-22 06:48:11.000000000 +1000
| +++ ieee1394/ohci1394.c	2005-05-03 14:11:25.000000000 +1000
| @@ -1566,6 +1566,9 @@ static void ohci_iso_recv_release_block(
|  
|  	struct dma_cmd *next = &recv->block[next_i];
|  	struct dma_cmd *prev = &recv->block[prev_i];
| +	
| +	if( (block < 0) || (block > recv->nblocks)) /* ignore out-of-range requests */
^^^^^^: if ((block < 0) ...


There are lots of good docs on submitting patches, e.g.:

linux/Documentation/SubmittingPatches
http://linux.yyz.us/patch-format.html
http://www.zip.com.au/~akpm/linux/patches/stuff/tpp.txt

Please follow the process.

---
~Randy
free agent --- http://www.madrone.org/donate/RFD1.html



