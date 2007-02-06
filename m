Message-Id: <45C859FB.76E4.0078.0@novell.com>
Date: Tue, 06 Feb 2007 09:35:39 +0000
From: "Jan Beulich" <jbeulich@novell.com>
Subject: Re: [PATCH] Missing critical phys_to_virt in lib/swiotlb.c
References: <1170614380.26464.52.camel@PISCES.MIT.EDU>
	<20070205133556.9b290d0a.akpm@linux-foundation.org>
	<200702060856.45473.ak@suse.de>
In-Reply-To: <200702060856.45473.ak@suse.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andi Kleen <ak@suse.de>
Cc: David Moore <dcm@mit.edu>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, linux-kernel <linux-kernel@vger.kernel.org>, discuss@x86-64.org

>Shouldn't be applied without further analysis.

I don't think further analysis is required before this change be done, the missing
conversion is rather obvious when comparing to all other functions in that file.

Whether the observed crashes really origin from the missing bits here is a
different question.

Jan



