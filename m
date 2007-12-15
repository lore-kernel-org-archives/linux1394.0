Date: Sat, 15 Dec 2007 14:01:56 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch 06/18] ieee1394: nopage
In-Reply-To: <20071205071627.360419000@nick.local0.net>
Message-ID: <tkrat.f2581cb1f798084e@s5r6.in-berlin.de>
References: <20071205071547.701344000@nick.local0.net>
	<20071205071627.360419000@nick.local0.net>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: npiggin@suse.de
Cc: akpm@linux-foundation.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On  5 Dec, npiggin@suse.de wrote:
> Convert ieee1394 from nopage to fault.
> Remove redundant vma range checks (correct resource range check is retained).

I finally did a brief runtime test.  Works for me with coriander,
dvgrab, and kino on x86-64.  Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-=== ==-- -====
http://arcgraph.de/sr/




