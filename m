Message-Id: <200503061052.j26Aq3EK005125@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: [patch 1/2] ieee1394/sbp2: use ssleep() instead of
 schedule_timeout()
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  6 02:53:17 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: domen@coderock.org

domen@coderock.org wrote:
> Use ssleep() instead of schedule_timeout() to guarantee the task
> delays as expected.

A slightly different patch went already into the linux1394 repo on
February 3rd and 5th (revs 1263 and 1265). I don't know whether it made
it into mainline yet.
-- 
Stefan Richter
-=====-=-=-= --== --==-
http://arcgraph.de/sr/




