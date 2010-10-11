Message-ID: <4CB35FE1.90103@s5r6.in-berlin.de>
Date: Mon, 11 Oct 2010 21:05:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: use non-reentrant workqueue where
	necessary
References: <tkrat.06dc43b96f9ab9bf@s5r6.in-berlin.de>
	<4CB3113E.1060403@kernel.org>
In-Reply-To: <4CB3113E.1060403@kernel.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tejun Heo <tj@kernel.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Tejun Heo wrote:
> For the workqueue part,
> 
> Acked-by: Tejun Heo <tj@kernel.org>

Thanks for looking at it.  (And for pointing out the reentrance issue with the
original system workqueue earlier during the cmwq postings.)
-- 
Stefan Richter
-=====-==-=- =-=- -=-==
http://arcgraph.de/sr/



