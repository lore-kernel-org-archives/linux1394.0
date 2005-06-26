Message-ID: <42BF39D5.9090401@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [PATCH] csr1212.c: array indexes may be out of bound
References: <200506261009.j5QA92MV017328@einhorn.in-berlin.de> <20050626150944.GB16451@phunnypharm.org> <42BF0FE4.2040003@s5r6.in-berlin.de> <42BF1966.5090006@s5r6.in-berlin.de> <20050626211820.GD16451@phunnypharm.org>
In-Reply-To: <20050626211820.GD16451@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 26 16:28:15 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> it would be easier to find the problem with an out of bound index causing
> corruption or a crash, than having it silently ignored and masked to some
> other unpexpected value.

You are right.
I will come up with a different patch in a few days or so.
-- 
Stefan Richter
-=====-=-=-= -==- ==-==
http://arcgraph.de/sr/



