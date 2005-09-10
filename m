Message-ID: <43237958.6030106@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: scsi device refcounting in sbp2
References: <200509102116.j8ALGqt8011874@einhorn.in-berlin.de> <1126392585.4813.79.camel@mulgrave>
In-Reply-To: <1126392585.4813.79.camel@mulgrave>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Sep 10 17:26:42 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, SCSI Mailing List <linux-scsi@vger.kernel.org>
Cc: James Bottomley <James.Bottomley@SteelEye.com>, Ben Collins <bcollins@debian.org>

James Bottomley wrote:
> ... and you also know that the user has requested an ejection if
> you get a slave_destroy() call on it.

Thanks for the clarification and suggestions. I'll try and see what 
works best.
-- 
Stefan Richter
-=====-=-=-= =--= -=-==
http://arcgraph.de/sr/



