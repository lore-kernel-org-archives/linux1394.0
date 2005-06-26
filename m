Message-ID: <42BF1966.5090006@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [PATCH] csr1212.c: array indexes may be out of bound
References: <200506261009.j5QA92MV017328@einhorn.in-berlin.de> <20050626150944.GB16451@phunnypharm.org> <42BF0FE4.2040003@s5r6.in-berlin.de>
In-Reply-To: <42BF0FE4.2040003@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 26 14:10:12 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

A side note: There are many occasions in the various 1394 drivers where 
indexes are used without boundary check. Although it might not be a very 
safe programming style, it is probably acceptable to trust the other 
drivers to a certain degree.

csr1212 is a bit of a different matter because of its intended usage as 
a kernel library and userspace library.
-- 
Stefan Richter
-=====-=-=-= -==- ==-=-
http://arcgraph.de/sr/



