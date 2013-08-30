Date: Fri, 30 Aug 2013 10:11:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] firewire: Fix deadlock at bus reset
Message-ID: <20130830101117.56332bc4@stein>
In-Reply-To: <c318d6ff545e333b2440eb5a5d359627@gatzka.org>
References: <1377543005-1255-1-git-send-email-stephan.gatzka@gmail.com>
	<1377543005-1255-2-git-send-email-stephan.gatzka@gmail.com>
	<20130829224627.40dba90a@stein>
	<c318d6ff545e333b2440eb5a5d359627@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On Aug 30 Stephan Gatzka wrote:
> Wouldn't it make sense to also post it to stable@vger.kernel.org to 
> merge it at least int 3.10.x ?

You are right.  In fact, being a fix for a regression which was introduced
by 3.2, it is material not only for the stable series but also the various
longterm series.  After Linus merged this, I will mail this patch or a
backport of it to stable.

Note to self:
  for 3.7...3.11 inclusive: 7a723c6ed9e9 and db9ae8fec7b1
  for 3.5...3.6 inclusive:  7a723c6ed9e9 and db9ae8fec7b1 | WQ_NON_REENTRANT
  for 3.2...3.4 inclusive:  db9ae8fec7b1 | WQ_NON_REENTRANT
-- 
Stefan Richter
-=====-===-= =--- ====-
http://arcgraph.de/sr/



