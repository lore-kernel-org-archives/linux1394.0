Message-ID: <42861DF3.5060806@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: concurrency in node mgmt/ bus mgmt
References: <200505111008.j4BA8jp00175@netlx014.civ.utwente.nl> <42827ECE.5070408@s5r6.in-berlin.de> <428618EF.6020002@s5r6.in-berlin.de>
In-Reply-To: <428618EF.6020002@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 14 08:49:48 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> However, nodemgr will perhaps get more concurrency for free at at some 
> point: http://www.kroah.com/log/2005/02/16/#todo

Although multithreading in Linux' driver core might help, we should 
parallelize the fetching of config ROMs anyway, or at least fetch new or 
changed ROMs _after_ all updates of unchanged devices were performed.
-- 
Stefan Richter
-=====-=-=-= -=-= -===-
http://arcgraph.de/sr/



