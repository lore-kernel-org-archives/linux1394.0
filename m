Message-ID: <470FB8F3.5050509@s5r6.in-berlin.de>
Date: Fri, 12 Oct 2007 20:12:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] ieee1394_core.c: use DEFINE_SPINLOCK for spinlock
	definition
References: <20071012175723.GE3564@traven>
In-Reply-To: <20071012175723.GE3564@traven>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias Kaehlcke <matthias.kaehlcke@gmail.com>
Cc: krh@redhat.com, akpm@linux-foundation.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Matthias Kaehlcke wrote:
> drivers/ieee1394/ieee1394_core.c: Define spinlock using
> DEFINE_SPINLOCK instead of assignment to SPIN_LOCK_UNLOCKED

Committed to linux1394-2.6.git, thanks.
-- 
Stefan Richter
-=====-=-=== =-=- -==--
http://arcgraph.de/sr/



