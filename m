Message-Id: <200311092338.hA9NcTAs019384@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: scsi detect with sbp2
In-Reply-To: <20031109055010.101BC2B9B23@lucent.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  9 15:39:18 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bonzo@lucent.com
Cc: linux1394-devel@lists.sourceforge.net

On  8 Nov, Timothy Jedlicka bonzopad wrote:
> In the 2.4.20 kernel with my scanner turned on, when I insmod sbp2.o it was 
> detected. In 2.4.22 I can not get it to detect my scanner at module load.

The behaviour was changed beginning with kernel 2.4.21.
http://marc.theaimsgroup.com/?l=linux1394-devel&m=105146259032250&w=2

> I was able to run the rescan-scsi script [...] then the scanner was detected.

Use this, or E. Andersen's scsi patch from www.linux1394.org.
-- 
Stefan Richter
-=====-=--== =-== -=-=-
http://arcgraph.de/sr/




