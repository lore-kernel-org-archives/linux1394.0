Message-ID: <455B6823.2080007@s5r6.in-berlin.de>
Date: Wed, 15 Nov 2006 20:18:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: make 1bit bitfield unsigned
References: <20061115181415.GA26751@dreamland.darkstar.lan>
In-Reply-To: <20061115181415.GA26751@dreamland.darkstar.lan>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Luca Tettamanti <kronos.it@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>, linux-kernel@vger.kernel.org

Luca Tettamanti wrote:
> A signed single-bit bitfield doesn't make much sense. Make it unsigned.
...
Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-==- =-== -====
http://arcgraph.de/sr/



