Message-ID: <43319733.4020006@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [correction] [PATCH 2.6.14-rc1 6/13] ieee1394: trivial optimization
References: <20050920213135.GC1114@conscoop.ottawa.on.ca> <200509202251.j8KMoxxw026608@einhorn.in-berlin.de> <20050921151028.GK1114@conscoop.ottawa.on.ca>
In-Reply-To: <20050921151028.GK1114@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 21 10:26:25 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> On Wed, Sep 21, 2005 at 12:50:56AM +0200, Stefan Richter wrote:
>> ieee1394/nodemgr:
>> Skip a superfluous pause that occured when the config ROM of a node
>> was scanned unsuccessfully.

This does not only happen if a link is for some reason unresponsive, but 
also if a node without link wrongly enables its "link active" self ID 
flag. A GWCTech 6-port hub does this.
-- 
Stefan Richter
-=====-=-=-= =--= =-=-=
http://arcgraph.de/sr/



