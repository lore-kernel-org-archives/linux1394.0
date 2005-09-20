Message-Id: <200509202248.j8KMm2xw026410@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2.6.14-rc1 7/13] ieee1394: fix for debug output
In-Reply-To: <20050920213135.GC1114@conscoop.ottawa.on.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 20 15:50:46 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, dan@dennedy.org, scjody@steamballoon.com

On 20 Sep, Jody McIntyre wrote:
> On Sun, Sep 18, 2005 at 01:14:56AM +0200, Stefan Richter wrote:
>> ieee1394:
>> Fix debug code so it prints the correct speed (was defaulting to 100, so
>> anything > 400 showed only 100).
> 
> This is a duplicate of patch 6.

Oops, I mixed the patches. Patch 7 is what I intended, patch 6 was meant
to be another one. The real patch 6 follows shortly...
-- 
Stefan Richter
-=====-=-=-= =--= =-=-=
http://arcgraph.de/sr/




