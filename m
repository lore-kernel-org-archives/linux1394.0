Message-ID: <3E1540AE.9070804@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: segmentation faults on bad handles
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  2 23:51:15 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

it looks like just about any of the iso functions will segfault if you 
do not have a good handle. Is this good or bad? It presents an 
interesting problem for me. I have a system which uses 1394 as its 
primary data aquistion source. However, in the event it can't find 
anything, the system is actually still able to be used with secondary 
data sources. It looks like I'll have to maintain a global boolean about 
whether the firewire layer's really all been initialized and wrap a 
check around each call to an libraw api. Hmmm.... Yeck.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




