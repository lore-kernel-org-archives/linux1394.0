Message-ID: <4359F2A8.6010209@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: looking for someone to test my topology tool
References: <8f84369495918147a74d7f8fde5806aa@key.net>
In-Reply-To: <8f84369495918147a74d7f8fde5806aa@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 22 01:08:27 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Travis Griggs <tgriggs@key.net>

Travis Griggs wrote on 2005-09-30:
> I've thrown together this little command line based topology inspection 
> tool. It's been really handy for us. I know it works well for and of the 
> SelfID packets that aren't of the "more" type. But I don't have any 
> devices I can put on a network that have more than 3 ports, so I never 
> get to exercise the code that deals with the "more" packets that show up 
> for 3+ port devices. I'm hoping there's someone on the list that does 
> have such a device in there topology,

A test with a 6-port hub with 5 ports in use:

|> lenth: 10 generation: 31 nodes: 7 sids: 8
|> [6] Root Node | Child @ 0,2 (link: active, contender: yes, 
source-of-reset: no, power-class: 1, gapCount: 63)
|>   [5] Parent @ 0 | Child @ 1,2 (link: active, contender: no, 
source-of-reset: no, power-class: 4, gapCount: 63)
|>     [4] Parent @ 0 | Leaf Node (link: active, contender: no, 
source-of-reset: yes, power-class: 4, gapCount: 63)
|>     [3] Parent @ 1 | Leaf Node (link: active, contender: no, 
source-of-reset: no, power-class: 0, gapCount: 63)
|>   [2] Parent @ 0 | Leaf Node (link: active, contender: no, 
source-of-reset: no, power-class: 4, gapCount: 63)
|> [1] Parent @ 1 | Leaf Node (link: active, contender: no, 
source-of-reset: no, power-class: 4, gapCount: 63)
|> [0] Parent @ 0 | Leaf Node (link: dead, contender: no, 
source-of-reset: no, power-class: 4, gapCount: 63)
|> This device id: 6

The indentation doesn't look right. The topology was:

[6] root, a PC with 3-port card, ports 0 and 2 connected to children
  |
  +--+ [5] hub
  |  |
  |  + [4] a leaf node on the hub
  |  |
  |  + [3] a leaf node on the hub
  |  |
  |  + [2] a leaf node on the hub
  |  |
  |  + [1] a leaf node on the hub
  |
  +- [1] a leaf node on the PC (another hub, without link)

Gscanbus does not display children of a node with more than 3 children, 
else I could have sent you a screenshot. But this is at least the selfID 
of the hub as shown by gscanbus:

Physical ID: 5
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: No
Power Class: -1W
Port 0: Connected to parent node
Port 1: Connected to child node
Port 2: Connected to child node
Port 3: Connected to child node
Port 4: Connected to child node
Port 5: Not connected
Init. reset: No

-- 
Stefan Richter
-=====-=-=-= =-=- =-==-
http://arcgraph.de/sr/



