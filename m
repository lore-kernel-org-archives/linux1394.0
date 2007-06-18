Date: Mon, 18 Jun 2007 19:51:44 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v3] firewire: optimize gap count with 1394b leaf nodes
In-Reply-To: <tkrat.4005606b2fa823cd@s5r6.in-berlin.de>
Message-ID: <tkrat.d9ab0e329f1ceb0a@s5r6.in-berlin.de>
References: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de> 
	<20070611184822.GA25812@redhat.com>
	<466DAB7E.6030504@s5r6.in-berlin.de> 
	<tkrat.d5a6632ddd0e44ee@s5r6.in-berlin.de>
	<59ad55d30706180918k4e2a04e4va8c6555938e5c742@mail.gmail.com>
	<tkrat.4005606b2fa823cd@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

> Table-based gap count optimization cannot be used if 1394b repeater PHYs
> are present.  But it does work with 1394b leaf nodes.

BTW, here are results from a stupid hdparm -tT test.  Devices used:
(A) 1394b PCIe card, (B) 1394b OXFW912 dual-disk stripeset, (C) 1394a
StorageLynx 2.5" disk.

(B) -- (A) -- (C) gives 47 MB/s for B and 21 MB/s for C, when only one
of B or C is used at a time.  This configuration works with legacy
arbitration and default gap count.

(B) -- (A) gives 70 MB/s.  It's BOSS arbitration of course.

(A) -- (C) gives 26 MB/s.  It's legacy arbitration with gap count = 5.
-- 
Stefan Richter
-=====-=-=== -==- =--=-
http://arcgraph.de/sr/




