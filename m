Message-Id: <200303052252.h25MqX07026550@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Western Digital 200GB Firewire and multihost access
In-Reply-To: <003601c2e348$ae408690$6500a8c0@Sotec01>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 14:54:26 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: rkab@optimumcomputing.com
Cc: linux1394-devel@lists.sourceforge.net

On  5 Mar, Roman Kab wrote:
> sbp2.c modified sbp2_exclusive_login=0 on both systems [...]
> Trying to load on both machine one will find the drive and the second will
> not.

The IDE bridge in the drive has to support that feature, too. (It
must support 'multiple initiators' if I'm not mistaken.) Not to
mention the capabilities of the filesystem to be used.
-- 
Stefan Richter
-=====-=--== --== --=-=
http://arcgraph.de/sr/




