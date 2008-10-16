Message-ID: <48F7A8A0.2080705@s5r6.in-berlin.de>
Date: Thu, 16 Oct 2008 22:48:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Survive more than 256 bus resets
References: <20081016195159.GA3369@redhat.com>
In-Reply-To: <20081016195159.GA3369@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> The "color" is used during the topology building after a bus reset,
> hovever in "strut fw_node"s it is stored in a u8, but in struct fw_card
> it is stored in an int.  When the value wraps in one struct, but not
> the other, disaster strikes.

This fixes http://bugzilla.kernel.org/show_bug.cgi?id=10922.  It's been 
committed to linux1394-2.6.git;  I will probably send a pull request 
with this fix in a few days.  Thanks a lot.
-- 
Stefan Richter
-=====-==--- =-=- =----
http://arcgraph.de/sr/



