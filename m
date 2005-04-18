Message-ID: <426420CD.9060207@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 hang on SiS chipset
References: <4257C68E.7010908@informatik.uni-bremen.de> <426237C9.7030900@s5r6.in-berlin.de> <42636F31.6030000@informatik.uni-bremen.de> <4263EFC7.8000603@s5r6.in-berlin.de> <D175EAAB-3177-47A9-9CEE-A57C37B1E5F4@mac.com> <426412D3.6060507@informatik.uni-bremen.de>
In-Reply-To: <426412D3.6060507@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 18 14:05:13 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Niels wrote:
>> Arne - did you try clearing the computer's contender bit and then  
>> cause a bus reset?

I have doubts that this would bring it nearer a usable state. It seems 
like if the link chip missed the outcome of the tree identification 
phase. Or the bus went into tree identification but the controller did 
not issue a bus reset interrupt before invalidating its nodeID register. 
Or something.

>> I don't know how you'd do that on linux.

There was an option added to ieee1394 (and the low-level drivers) that 
lets you disable IRM capability. Similar points in the code would have 
to be modified to remove cycle master capability.
-- 
Stefan Richter
-=====-=-=-= -=-- =--=-
http://arcgraph.de/sr/



