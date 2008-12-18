Message-ID: <494AD72B.5050107@s5r6.in-berlin.de>
Date: Fri, 19 Dec 2008 00:05:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/4] firewire: cdev: use an idr rather than a linked list
	for resources
References: <20081124163728.GA5826@redhat.com>
	<492AEED8.9030102@s5r6.in-berlin.de>
	<492AEF9D.5010307@s5r6.in-berlin.de>
	<tkrat.7bf80e1dd5c90f36@s5r6.in-berlin.de>
	<tkrat.c14b3f03d12b2b29@s5r6.in-berlin.de>
	<494AD224.4000200@s5r6.in-berlin.de>
In-Reply-To: <494AD224.4000200@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>, linux-kernel@vger.kernel.org

I wrote:
> Back to the drawing board.  This patch breaks FCP for dvgrab, kino,
> gscanbus

and testlibraw.  Before:
[...]
  - testing FCP monitoring on local node
    got fcp command from node 0 of 8 bytes: 01 23 45 67 89 ab cd ef
    got fcp response from node 0 of 8 bytes: 01 23 45 67 89 ab cd ef

[...]

After:
[...]
  - testing FCP monitoring on local node

[...]

This is the only test of testlibraw which fails now.
-- 
Stefan Richter
-=====-==--- ==-- =--==
http://arcgraph.de/sr/



