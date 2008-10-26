Date: Sun, 26 Oct 2008 12:13:07 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Patch] firewire: don't leak dma memory on module removal
In-Reply-To: <20081022195942.GA8121@redhat.com>
Message-ID: <tkrat.87177098c8030ff6@s5r6.in-berlin.de>
References: <20081022195942.GA8121@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On 22 Oct, Jay Fenlason wrote:
> The transmit and receive context dma memory was not being freed on
> module removal.  Neither was the config rom memory.  Fix that.
> 
> The ab->next assignment is pure paranoia.

Thanks.  Committed to linux1394-2.6.git with small whitespace changes,
candidate for 2.6.28-rcX.

> Also included here is a fix for a typo in a comment in fw-card.c It
> can safely be split into a separate patch.

I will put this into another patch which deals with fw-card, e.g. your
card refcounting patch.
-- 
Stefan Richter
-=====-==--- =-=- ==-=-
http://arcgraph.de/sr/




