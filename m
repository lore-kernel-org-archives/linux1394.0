Message-ID: <4C5B31C7.4000109@s5r6.in-berlin.de>
Date: Thu, 05 Aug 2010 23:48:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 11/42] drivers/ieee1394: Adjust confusing if indentation
References: <Pine.LNX.4.64.1008052219530.31692@ask.diku.dk>
In-Reply-To: <Pine.LNX.4.64.1008052219530.31692@ask.diku.dk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Julia Lawall <julia@diku.dk>
Cc: linux1394-devel@lists.sourceforge.net, kernel-janitors@vger.kernel.org, linux-kernel@vger.kernel.org

Julia Lawall wrote:
> Indent the branch of an if.

Committed to linux1394-2.6.git.

> The semantic match that finds this problem is as follows:

It did not find this line though:
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blob;f=Documentation/feature-removal-schedule.txt;h=be7030e4dd73697ed5b979f02b6841dac7bb69c0#l549
-- 
Stefan Richter
-=====-==-=- =--- --=-=
http://arcgraph.de/sr/



